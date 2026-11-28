import 'dart:async';

import 'package:campus_companion_finals/main.dart';
import 'package:campus_companion_finals/models/random_user.dart';
import 'package:campus_companion_finals/screens/community_profile_screen.dart';
import 'package:campus_companion_finals/screens/home_screen.dart';
import 'package:campus_companion_finals/services/random_user_service.dart';
import 'package:campus_companion_finals/widgets/community_profile_card.dart';
import 'package:campus_companion_finals/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/random_user_fixture.dart';

final openProfile = find.byKey(const ValueKey('openCommunityProfile'));
final refresh = find.byKey(const ValueKey('communityRefresh'));
final detail = find.byType(CommunityProfileScreen);
final goHome = find.byKey(const ValueKey('communityDetailBack'));

RandomUser sampleUser([String first = 'Alex']) =>
    RandomUser.fromJson(sampleJson(first: first));

Widget fakeAvatar(String url) => SizedBox(
      key: ValueKey(url), width: 96, height: 96,
    );

Widget app(RandomUserLoader loader) => CampusCompanionApp(
      loadCommunityProfile: loader, communityAvatarBuilder: fakeAvatar,
    );

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
}

Finder field(String label) => find.byKey(ValueKey('communityDetail$label'));

void viewport(WidgetTester tester, Size size, {double scale = 1}) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

void main() {
  testWidgets('Select exact user and show all approved detail values without refetch',
      (tester) async {
    final selected = sampleUser();
    var requests = 0;
    await tester.pumpWidget(app(() async { requests++; return selected; }));
    await tester.pumpAndSettle();
    await tapVisible(tester, openProfile);
    await tester.pumpAndSettle();
    expect(tester.widget<CommunityProfileScreen>(detail).user, same(selected));
    expect(find.byKey(ValueKey(selected.pictureUrl)), findsOneWidget);
    expect(find.text(selected.fullName), findsOneWidget);
    for (final entry in {
      'Email': selected.email, 'Phone': selected.phone,
      'City': selected.city, 'Country': selected.country,
      'Username': selected.username, 'UUID': selected.uuid,
    }.entries) {
      expect(tester.widget<Text>(field(entry.key)).data, entry.value);
    }
    expect(find.text('fixture-only'), findsNothing);
    expect(find.text('Password'), findsNothing);
    expect(requests, 1);
  });

  testWidgets('Go Home retains exact Home state, profile and scroll offset',
      (tester) async {
    viewport(tester, const Size(393, 852));
    final selected = sampleUser();
    var requests = 0;
    await tester.pumpWidget(app(() async { requests++; return selected; }));
    await tester.pumpAndSettle();
    await tester.ensureVisible(openProfile);
    await tester.pumpAndSettle();
    final home = tester.element(find.byType(HomeScreen));
    final card = tester.state(find.byType(CommunityProfileCard));
    final scroll = tester.state<ScrollableState>(find.byType(Scrollable));
    final offset = scroll.position.pixels;
    expect(offset, greaterThan(0));
    await tester.tap(openProfile);
    await tester.pumpAndSettle();
    await tapVisible(tester, goHome);
    await tester.pumpAndSettle();
    expect(tester.element(find.byType(HomeScreen)), same(home));
    expect(tester.state(find.byType(CommunityProfileCard)), same(card));
    expect(tester.state<ScrollableState>(find.byType(Scrollable)), same(scroll));
    expect(scroll.position.pixels, closeTo(offset, 0.01));
    expect(find.text(selected.fullName), findsOneWidget);
    expect(requests, 1);
  });

  testWidgets('AppBar and system back preserve user; refresh selects new object',
      (tester) async {
    final first = sampleUser();
    final second = sampleUser('Sam');
    var requests = 0;
    await tester.pumpWidget(app(() async => ++requests == 1 ? first : second));
    await tester.pumpAndSettle();
    await tapVisible(tester, openProfile);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(requests, 1);
    await tapVisible(tester, refresh);
    await tester.pumpAndSettle();
    await tapVisible(tester, openProfile);
    await tester.pumpAndSettle();
    expect(tester.widget<CommunityProfileScreen>(detail).user, same(second));
    expect(find.text(first.fullName), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(second.fullName), findsOneWidget);
    expect(requests, 2);
  });

  testWidgets('Detail snapshot remains unchanged when pending refresh completes',
      (tester) async {
    final first = sampleUser();
    final second = sampleUser('Sam');
    final pending = Completer<RandomUser>();
    var requests = 0;
    await tester.pumpWidget(app(() => ++requests == 1
        ? Future.value(first) : pending.future));
    await tester.pumpAndSettle();
    await tapVisible(tester, refresh);
    await tester.pump();
    await tapVisible(tester, openProfile);
    // Fixed-duration frames: an indeterminate progress indicator may be active.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.widget<CommunityProfileScreen>(detail).user, same(first));
    pending.complete(second);
    await tester.pumpAndSettle();
    expect(tester.widget<CommunityProfileScreen>(detail).user, same(first));
    expect(find.text(first.fullName), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text(second.fullName), findsOneWidget);
    expect(requests, 2);
  });

  testWidgets('Missing individual details display Not provided', (tester) async {
    final json = sampleJson()..remove('email')..remove('phone')
      ..remove('location')..remove('login');
    await tester.pumpWidget(MaterialApp(home: CommunityProfileScreen(
      user: RandomUser.fromJson(json), avatarBuilder: fakeAvatar,
    )));
    await tester.pumpAndSettle();
    expect(find.text('Not provided'), findsNWidgets(6));
    expect(find.text('Alex Morgan'), findsOneWidget);
  });

  testWidgets('Long email and UUID wrap on a compact phone with large text',
      (tester) async {
    viewport(tester, const Size(320, 568), scale: 2.5);
    final email = '${List.filled(12, 'long').join()}@example.com';
    const uuid = '6bd93018-33f7-4fd6-9cef-8194ca791624';
    final json = sampleJson();
    json['email'] = email;
    json['login'] = {'uuid': uuid};
    await tester.pumpWidget(MaterialApp(home: CommunityProfileScreen(
      user: RandomUser.fromJson(json), avatarBuilder: fakeAvatar,
    )));
    await tester.pumpAndSettle();
    for (final label in ['Email', 'UUID']) {
      await tester.ensureVisible(field(label));
      await tester.pumpAndSettle();
      final text = tester.widget<Text>(field(label));
      expect(text.data, label == 'Email' ? email : uuid);
      expect(text.softWrap, isTrue);
      expect(text.maxLines, isNull);
      expect(tester.getRect(field(label)).right, lessThanOrEqualTo(320));
    }
    await tester.ensureVisible(goHome);
    await tester.pumpAndSettle();
    expect(goHome.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Wide detail layout remains centered and constrained', (tester) async {
    viewport(tester, const Size(1200, 800));
    await tester.pumpWidget(MaterialApp(home: CommunityProfileScreen(
      user: sampleUser(), avatarBuilder: fakeAvatar,
    )));
    await tester.pumpAndSettle();
    final name = find.byKey(const ValueKey('communityDetailName'));
    expect(tester.getCenter(name).dx, closeTo(600, 1));
    expect(tester.getSize(goHome).width, lessThanOrEqualTo(640));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Production detail uses selected image URL and 112-pixel avatar',
      (tester) async {
    final selected = sampleUser();
    await tester.pumpWidget(MaterialApp(home: CommunityProfileScreen(user: selected)));
    final avatar = tester.widget<UserAvatar>(find.byType(UserAvatar));
    expect(avatar.url, selected.pictureUrl);
    expect(avatar.radius, 56);
    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as NetworkImage).url, selected.pictureUrl);
    final fallback = image.errorBuilder!(tester.element(find.byType(Image)),
        Exception('unavailable image'), null);
    expect(fallback.key, const ValueKey('avatarFallback'));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  for (final kind in RandomUserFailure.values) {
    testWidgets('${kind.name} error is readable, no empty selection, retry recovers',
        (tester) async {
      var requests = 0;
      final selected = sampleUser();
      await tester.pumpWidget(app(() async {
        if (++requests == 1) throw RandomUserException(kind);
        return selected;
      }));
      await tester.pumpAndSettle();
      expect(find.text(RandomUserException(kind).message), findsOneWidget);
      expect(openProfile, findsNothing);
      expect(find.text('Retry'), findsOneWidget);
      await tapVisible(tester, refresh);
      await tester.pumpAndSettle();
      expect(find.text(selected.fullName), findsOneWidget);
      expect(openProfile, findsOneWidget);
      expect(requests, 2);
    });
  }

  testWidgets('Failed refresh keeps old profile selectable and retry replaces it',
      (tester) async {
    final first = sampleUser();
    final second = sampleUser('Sam');
    var requests = 0;
    await tester.pumpWidget(app(() async {
      requests++;
      if (requests == 2) throw const RandomUserException(RandomUserFailure.server);
      return requests == 1 ? first : second;
    }));
    await tester.pumpAndSettle();
    await tapVisible(tester, refresh);
    await tester.pumpAndSettle();
    expect(find.text('Previous profile is still displayed.'), findsOneWidget);
    await tapVisible(tester, openProfile);
    await tester.pumpAndSettle();
    expect(tester.widget<CommunityProfileScreen>(detail).user, same(first));
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tapVisible(tester, refresh);
    await tester.pumpAndSettle();
    expect(find.text(second.fullName), findsOneWidget);
    expect(requests, 3);
  });
}
