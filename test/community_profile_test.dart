import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_companion_finals/main.dart';
import 'package:campus_companion_finals/models/random_user.dart';
import 'package:campus_companion_finals/services/random_user_service.dart';
import 'package:campus_companion_finals/widgets/community_profile_card.dart';
import 'package:campus_companion_finals/widgets/user_avatar.dart';

import 'support/random_user_fixture.dart';

RandomUser user(String first) => RandomUser.fromJson(sampleJson(first: first));
Finder get refresh => find.byKey(const ValueKey('communityRefresh'));
Widget harness(RandomUserLoader loader) => MaterialApp(home: Scaffold(
  body: SingleChildScrollView(child: CommunityProfileCard(
    loadUser: loader,
    avatarBuilder: (url) => SizedBox(key: ValueKey(url), width: 96, height: 96),
  )),
));

void main() {
  testWidgets('Initial request happens once, loading is visible, rebuild does not refetch',
      (tester) async {
    final pending = Completer<RandomUser>();
    var count = 0;
    Future<RandomUser> load() { count++; return pending.future; }
    await tester.pumpWidget(harness(load));
    expect(count, 1);
    expect(find.text('Loading community profile...'), findsOneWidget);
    expect(tester.widget<ElevatedButton>(refresh).onPressed, isNull);
    await tester.pumpWidget(harness(load));
    expect(count, 1);
    pending.complete(user('Alex'));
    await tester.pumpAndSettle();
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.byKey(const ValueKey('https://example.com/Alex.jpg')), findsOneWidget);
    expect(find.text('Generated sample profile'), findsOneWidget);
    expect(find.text('Refresh'), findsOneWidget);
  });

  testWidgets('Refresh requests new data and blocks concurrent callbacks', (tester) async {
    final pending = Completer<RandomUser>();
    var count = 0;
    Future<RandomUser> load() => ++count == 1 ? Future.value(user('Alex')) : pending.future;
    await tester.pumpWidget(harness(load));
    await tester.pumpAndSettle();
    final callback = tester.widget<ElevatedButton>(refresh).onPressed!;
    callback();
    callback(); // Even before the next frame, the loading guard blocks reentry.
    await tester.pump();
    expect(count, 2);
    expect(find.text('Refreshing community profile...'), findsOneWidget);
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(tester.widget<ElevatedButton>(refresh).onPressed, isNull);
    pending.complete(user('Sam'));
    await tester.pumpAndSettle();
    expect(find.text('Sam Morgan'), findsOneWidget);
    expect(find.text('Alex Morgan'), findsNothing);
    expect(find.byKey(const ValueKey('https://example.com/Sam.jpg')), findsOneWidget);
  });

  testWidgets('Initial failure offers Retry and recovers', (tester) async {
    var count = 0;
    Future<RandomUser> load() async {
      if (++count == 1) throw const RandomUserException(RandomUserFailure.network);
      return user('Alex');
    }
    await tester.pumpWidget(harness(load));
    await tester.pumpAndSettle();
    expect(find.text('Check your internet connection and try again.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    await tester.ensureVisible(refresh);
    await tester.pump();
    await tester.tap(refresh);
    await tester.pumpAndSettle();
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(count, 2);
  });

  testWidgets('Failed refresh retains previous user and retry updates it', (tester) async {
    var count = 0;
    Future<RandomUser> load() async {
      count++;
      if (count == 2) throw const RandomUserException(RandomUserFailure.timeout);
      return user(count == 1 ? 'Alex' : 'Sam');
    }
    await tester.pumpWidget(harness(load));
    await tester.pumpAndSettle();
    await tester.ensureVisible(refresh);
    await tester.pump();
    await tester.tap(refresh);
    await tester.pumpAndSettle();
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('Refresh unsuccessful'), findsOneWidget);
    expect(find.text('Previous profile is still displayed.'), findsOneWidget);
    await tester.ensureVisible(refresh);
    await tester.pump();
    await tester.tap(refresh);
    await tester.pumpAndSettle();
    expect(find.text('Sam Morgan'), findsOneWidget);
    expect(find.text('Refresh unsuccessful'), findsNothing);
  });

  testWidgets('Disposal before response does not update disposed state', (tester) async {
    final pending = Completer<RandomUser>();
    await tester.pumpWidget(harness(() => pending.future));
    await tester.pumpWidget(const SizedBox.shrink());
    pending.complete(user('Alex'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Disposal before failed response does not update disposed state',
      (tester) async {
    final pending = Completer<RandomUser>();
    await tester.pumpWidget(harness(() => pending.future));
    await tester.pumpWidget(const SizedBox.shrink());
    pending.completeError(const RandomUserException(RandomUserFailure.network));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Unexpected loader exception offers generic retry', (tester) async {
    var requests = 0;
    await tester.pumpWidget(harness(() async {
      if (++requests == 1) throw StateError('internal test detail');
      return user('Alex');
    }));
    await tester.pumpAndSettle();
    expect(find.text('Unable to load the profile. Please try again.'), findsOneWidget);
    expect(find.textContaining('internal test detail'), findsNothing);
    await tester.ensureVisible(refresh);
    await tester.pump();
    await tester.tap(refresh);
    await tester.pumpAndSettle();
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(requests, 2);
  });

  testWidgets('Home navigation stays usable and keeps community state while offline',
      (tester) async {
    var count = 0;
    Future<RandomUser> load() async {
      count++;
      throw const RandomUserException(RandomUserFailure.network);
    }
    await tester.pumpWidget(CampusCompanionApp(loadCommunityProfile: load));
    await tester.pumpAndSettle();
    final card = tester.state(find.byType(CommunityProfileCard));
    final profile = find.byKey(const ValueKey('openProfile'));
    await tester.ensureVisible(profile);
    await tester.tap(profile);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('drawer:/about')));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(tester.state(find.byType(CommunityProfileCard)), same(card));
    expect(count, 1);
    expect(find.text('Campus Resources'), findsOneWidget);
  });

  testWidgets('Community card fits a compact viewport with large text', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    tester.platformDispatcher.textScaleFactorTestValue = 2.5;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(harness(() async => user('Long sample first name')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(refresh);
    await tester.pumpAndSettle();
    expect(tester.getRect(refresh).right, lessThanOrEqualTo(320));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Avatar with no URL shows a fallback without any network request',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: UserAvatar(url: '')));
    expect(find.byKey(const ValueKey('avatarFallback')), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });

  testWidgets('Network avatar uses correct URL and has loading and error builders',
      (tester) async {
    // Flutter widget tests intercept network requests; inspect the configured
    // image and exercise its builders without depending on a real download.
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body:
      UserAvatar(url: 'https://example.com/avatar.jpg'))));
    final finder = find.byType(Image);
    final image = tester.widget<Image>(finder);
    final context = tester.element(finder);
    expect((image.image as NetworkImage).url, 'https://example.com/avatar.jpg');
    expect(image.semanticLabel, 'Generated community profile picture');
    const child = SizedBox();
    expect(image.loadingBuilder!(context, child, null), same(child));
    expect(image.frameBuilder!(context, child, 0, false), same(child));
    expect(image.frameBuilder!(context, child, null, true), same(child));
    final waiting = image.frameBuilder!(context, child, null, false) as ColoredBox;
    expect((waiting.child as Semantics).properties.label, 'Loading profile picture');
    expect(image.loadingBuilder!(context, waiting, null), same(waiting));
    final loading = image.loadingBuilder!(context, child,
        const ImageChunkEvent(
  cumulativeBytesLoaded: 1,
  expectedTotalBytes: 100,
)) as ColoredBox;
    expect((loading.child as Semantics).properties.label, 'Loading profile picture');
    final fallback = image.errorBuilder!(context, Exception('image unavailable'), null);
    expect(fallback.key, const ValueKey('avatarFallback'));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
