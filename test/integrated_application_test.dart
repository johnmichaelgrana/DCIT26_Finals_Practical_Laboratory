import 'dart:async';
import 'dart:convert';

import 'package:campus_companion_finals/data/campus_resources.dart';
import 'package:campus_companion_finals/data/student_data.dart';
import 'package:campus_companion_finals/main.dart';
import 'package:campus_companion_finals/screens/about_screen.dart';
import 'package:campus_companion_finals/screens/community_profile_screen.dart';
import 'package:campus_companion_finals/screens/home_screen.dart';
import 'package:campus_companion_finals/screens/profile_screen.dart';
import 'package:campus_companion_finals/screens/resource_detail_screen.dart';
import 'package:campus_companion_finals/services/random_user_service.dart';
import 'package:campus_companion_finals/widgets/campus_page_body.dart';
import 'package:campus_companion_finals/widgets/community_profile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/random_user_fixture.dart';

Finder target(String key) => find.byKey(ValueKey(key));

http.Response profileResponse(String first) => http.Response.bytes(
      utf8.encode(jsonEncode({'results': [sampleJson(first: first)]})),
      200,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );

Widget application(RandomUserService service) => CampusCompanionApp(
      loadCommunityProfile: service.fetch,
      communityAvatarBuilder: (url) => SizedBox(
        key: ValueKey(url), width: 96, height: 96,
      ),
    );

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(target(key));
  await tester.pump();
  await tester.tap(target(key));
  await tester.pumpAndSettle();
}

Future<void> openDrawer(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Open navigation menu'));
  await tester.pumpAndSettle();
}

void expectPage(String key) {
  expect(find.byType(CampusPageBody), findsOneWidget);
  expect(target(key), findsOneWidget);
  expect(find.byType(Scrollable), findsOneWidget);
}

void main() {
  testWidgets('Complete connected journey uses one Home and two HTTP requests',
      (tester) async {
    var requests = 0;
    final client = MockClient((request) async {
      expect(request.method, 'GET');
      expect(request.url, RandomUserService.endpoint);
      return profileResponse(++requests == 1 ? 'Alex' : 'Sam');
    });
    addTearDown(client.close);
    await tester.pumpWidget(application(RandomUserService(client: client)));
    await tester.pumpAndSettle();
    final home = tester.element(find.byType(HomeScreen));
    final community = tester.state(find.byType(CommunityProfileCard));
    expectPage('homeScroll');
    expect(find.text('Alex Morgan'), findsOneWidget);

    await tapKey(tester, 'openProfile');
    expect(find.byType(ProfileScreen), findsOneWidget);
    expectPage('profileScroll');
    expect(find.text(StudentData.skills), findsOneWidget);
    await tapKey(tester, 'profileGoHome');

    await openDrawer(tester);
    await tapKey(tester, 'drawer:/about');
    expect(find.byType(AboutScreen), findsOneWidget);
    expectPage('aboutScroll');
    await openDrawer(tester);
    await tapKey(tester, 'drawer:/');

    for (final resource in campusResources) {
      await tapKey(tester, resource.id);
      final detail = find.byType(ResourceDetailScreen);
      expect(tester.widget<ResourceDetailScreen>(detail).resource, same(resource));
      expectPage('resourceDetailScroll');
      expect(find.text(resource.description), findsOneWidget);
      await tapKey(tester, 'resourceBack');
    }
    expect(requests, 1);
    await tapKey(tester, 'openCommunityProfile');
    expectPage('communityDetailScroll');
    expect(tester.widget<CommunityProfileScreen>(
        find.byType(CommunityProfileScreen)).user.fullName, 'Alex Morgan');
    expect(find.text('sample@example.com'), findsOneWidget);
    expect(find.text('fixture-only'), findsNothing);
    await tapKey(tester, 'communityDetailBack');
    await tapKey(tester, 'communityRefresh');
    expect(find.text('Sam Morgan'), findsOneWidget);
    await tapKey(tester, 'openCommunityProfile');
    expect(tester.widget<CommunityProfileScreen>(
        find.byType(CommunityProfileScreen)).user.fullName, 'Sam Morgan');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(tester.element(find.byType(HomeScreen)), same(home));
    expect(tester.state(find.byType(CommunityProfileCard)), same(community));
    expect(requests, 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Offline Home supports local routes and HTTP retry recovers',
      (tester) async {
    var requests = 0;
    final client = MockClient((_) async {
      if (++requests == 1) throw http.ClientException('offline');
      return profileResponse('Alex');
    });
    addTearDown(client.close);
    await tester.pumpWidget(application(RandomUserService(client: client)));
    await tester.pumpAndSettle();
    final home = tester.element(find.byType(HomeScreen));
    expect(find.text('Check your internet connection and try again.'), findsOneWidget);
    expect(target('openCommunityProfile'), findsNothing);
    await tapKey(tester, 'openProfile');
    await tapKey(tester, 'profileGoHome');
    await tapKey(tester, 'RES-003');
    expect(find.text(campusResources.last.description), findsOneWidget);
    await tapKey(tester, 'resourceBack');
    await openDrawer(tester);
    await tapKey(tester, 'drawer:/about');
    await tapKey(tester, 'aboutGoHome');
    expect(requests, 1);
    expect(find.text('Retry'), findsOneWidget);
    await tapKey(tester, 'communityRefresh');
    await tapKey(tester, 'openCommunityProfile');
    expect(find.text('Alex Morgan'), findsOneWidget);
    await tapKey(tester, 'communityDetailBack');
    expect(tester.element(find.byType(HomeScreen)), same(home));
    expect(requests, 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Initial HTTP request can complete while a local route is open',
      (tester) async {
    final pending = Completer<http.Response>();
    var requests = 0;
    final client = MockClient((_) {
      requests++;
      return pending.future;
    });
    addTearDown(client.close);
    await tester.pumpWidget(application(RandomUserService(client: client)));
    await tester.pump();
    expect(find.text('Loading community profile...'), findsOneWidget);
    final home = tester.element(find.byType(HomeScreen));
    await tester.ensureVisible(target('openProfile'));
    await tester.pump();
    await tester.tap(target('openProfile'));
    // Do not wait for all animations while an indeterminate spinner is active.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(ProfileScreen), findsOneWidget);
    pending.complete(profileResponse('Alex'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileScreen), findsOneWidget);
    await tapKey(tester, 'profileGoHome');
    expect(tester.element(find.byType(HomeScreen)), same(home));
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(requests, 1);
    expect(tester.takeException(), isNull);
  });
}
