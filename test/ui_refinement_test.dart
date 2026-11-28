import 'dart:async';

import 'package:campus_companion_finals/models/random_user.dart';
import 'package:campus_companion_finals/services/random_user_service.dart';
import 'package:campus_companion_finals/theme/app_style.dart';
import 'package:campus_companion_finals/widgets/campus_page_body.dart';
import 'package:campus_companion_finals/widgets/community_profile_card.dart';
import 'package:campus_companion_finals/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/random_user_fixture.dart';
import 'support/test_app.dart';

Widget harness(RandomUserLoader loader) => MaterialApp(
      theme: AppStyle.lightTheme(),
      home: Scaffold(body: SingleChildScrollView(child: CommunityProfileCard(
        loadUser: loader,
        avatarBuilder: (_) => const SizedBox(width: 96, height: 96),
      ))),
    );

void main() {
  test('Shared text and button styles retain the palette and minimum height', () {
    expect(AppStyle.caption.color, AppStyle.muted);
    expect(AppStyle.label.color, AppStyle.green);
    expect(AppStyle.detailTitle.color, AppStyle.ink);
    expect(AppStyle.primaryButton().minimumSize!.resolve({})!.height, 48);
    expect(AppStyle.secondaryButton().minimumSize!.resolve({})!.height, 48);
    expect(AppStyle.secondaryButton().foregroundColor!.resolve({}), AppStyle.green);
    expect(AppStyle.secondaryButton().backgroundColor!.resolve({}), Colors.white);
    expect(AppStyle.primaryButton().backgroundColor!.resolve({}), AppStyle.green);
  });

  testWidgets('Home section headings carry explicit accessibility header roles',
      (tester) async {
    await tester.pumpWidget(testApp);
    await tester.pumpAndSettle();
    final headings = find.byType(CampusSectionHeading);
    expect(headings, findsNWidgets(3));
    for (final title in ['My Profile', 'Campus Resources', 'Community Profile']) {
      final heading = find.widgetWithText(CampusSectionHeading, title);
      expect(heading, findsOneWidget);
      final semantics = tester.widget<Semantics>(find.descendant(
        of: heading, matching: find.byType(Semantics),
      ));
      expect(semantics.properties.header, isTrue);
    }
  });

  testWidgets('Loading, error and success retain clear actions and visual states',
      (tester) async {
    final pending = Completer<RandomUser>();
    var requests = 0;
    await tester.pumpWidget(harness(() => ++requests == 1
        ? pending.future : Future.value(RandomUser.fromJson(sampleJson()))));
    final button = find.byKey(const ValueKey('communityRefresh'));
    final loading = find.byKey(const ValueKey('communityLoadingPanel'));
    final error = find.byKey(const ValueKey('communityErrorPanel'));
    expect(loading, findsOneWidget);
    expect(tester.widget<ElevatedButton>(button).onPressed, isNull);
    pending.completeError(const RandomUserException(RandomUserFailure.network));
    await tester.pumpAndSettle();
    expect(loading, findsNothing);
    expect(error, findsOneWidget);
    expect((tester.widget<Container>(error).decoration as BoxDecoration).color,
        AppStyle.errorSurface);
    expect(find.text('Retry'), findsOneWidget);
    await tester.ensureVisible(button);
    await tester.pump();
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(error, findsNothing);
    expect(find.text('Refresh'), findsOneWidget);
    expect(find.text('View profile details'), findsOneWidget);
    expect(tester.widget<ElevatedButton>(button).style!.backgroundColor!.resolve({}),
        Colors.white);
    expect(requests, 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Toolbar reserves additional height for large text', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    tester.platformDispatcher.textScaleFactorTestValue = 2.5;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(testApp);
    await tester.pumpAndSettle();
    final appBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(appBar.toolbarHeight, greaterThan(kToolbarHeight));
    expect(find.byTooltip('Open navigation menu').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Unavailable avatar has a descriptive accessibility label', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: UserAvatar(url: '')));
    final fallback = find.byKey(const ValueKey('avatarFallback'));
    final semantics = tester.widget<Semantics>(find.descendant(
      of: fallback, matching: find.byType(Semantics),
    ).first);
    expect(semantics.properties.label, 'Profile picture unavailable');
    expect(semantics.properties.image, isTrue);
    expect(find.byType(Image), findsNothing);
  });
}
