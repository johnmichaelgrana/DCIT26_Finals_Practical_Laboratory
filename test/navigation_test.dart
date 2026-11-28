import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_companion_finals/data/student_data.dart';
import 'package:campus_companion_finals/main.dart';
import 'package:campus_companion_finals/screens/about_screen.dart';
import 'package:campus_companion_finals/screens/home_screen.dart';
import 'package:campus_companion_finals/screens/profile_screen.dart';

Future<void> launch(WidgetTester tester) async {
  await tester.pumpWidget(const CampusCompanionApp());
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  final target = find.byKey(ValueKey(key));
  if (key.startsWith('drawer:')) {
    // Drawer entries may be lazily built on short or large-text displays.
    await tester.scrollUntilVisible(
      target,
      80,
      scrollable: find.descendant(
        of: find.byType(Drawer),
        matching: find.byType(Scrollable),
      ),
    );
  } else {
    await tester.ensureVisible(target);
  }
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> openDrawer(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Open navigation menu'));
  await tester.pumpAndSettle();
}

void viewport(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('Home pushes Profile; AppBar back preserves Home element',
      (tester) async {
    await launch(tester);
    final home = tester.element(find.byType(HomeScreen));
    await tapKey(tester, 'openProfile');
    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
    expect(ModalRoute.of(tester.element(find.byType(ProfileScreen)))!.canPop,
        isTrue);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.element(find.byType(HomeScreen)), same(home));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Profile contains all six original fields and Go Home works',
      (tester) async {
    await launch(tester);
    await tapKey(tester, 'openProfile');
    for (final label in ['Name', 'Age', 'Course/Year/Section', 'About me',
      'Achievements', 'Skills']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text(StudentData.name), findsNWidgets(2));
    expect(find.text(StudentData.course), findsNWidgets(2));
    for (final value in [StudentData.age, StudentData.about,
      StudentData.achievements, StudentData.skills]) {
      expect(find.text(value), findsOneWidget);
    }
    await tapKey(tester, 'profileGoHome');
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(ProfileScreen), findsNothing);
  });

  testWidgets('Drawer has two entries, with correct selected states',
      (tester) async {
    await launch(tester);
    await openDrawer(tester);
    final home = find.byKey(const ValueKey('drawer:/'));
    final about = find.byKey(const ValueKey('drawer:/about'));
    expect(tester.widget<ListTile>(home).selected, isTrue);
    expect(tester.widget<ListTile>(about).selected, isFalse);
    await tapKey(tester, 'drawer:/about');
    expect(find.byType(AboutScreen), findsOneWidget);
    expect(ModalRoute.of(tester.element(find.byType(AboutScreen)))!.settings.name,
        '/about');
    await openDrawer(tester);
    expect(tester.widget<ListTile>(home).selected, isFalse);
    expect(tester.widget<ListTile>(about).selected, isTrue);
    await tapKey(tester, 'drawer:/');
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(AboutScreen), findsNothing);
  });

  testWidgets('Selecting current Drawer entry only closes Drawer',
      (tester) async {
    await launch(tester);
    final home = tester.element(find.byType(HomeScreen));
    await openDrawer(tester);
    await tapKey(tester, 'drawer:/');
    expect(tester.element(find.byType(HomeScreen)), same(home));
    expect(tester.state<ScaffoldState>(find.byType(Scaffold)).isDrawerOpen,
        isFalse);
    await openDrawer(tester);
    await tapKey(tester, 'drawer:/about');
    final about = tester.element(find.byType(AboutScreen));
    await openDrawer(tester);
    await tapKey(tester, 'drawer:/about');
    expect(tester.element(find.byType(AboutScreen)), same(about));
    expect(tester.state<ScaffoldState>(find.byType(Scaffold)).isDrawerOpen,
        isFalse);
    await tapKey(tester, 'aboutGoHome');
    expect(tester.element(find.byType(HomeScreen)), same(home));
    expect(ModalRoute.of(home)!.isFirst, isTrue);
    expect(ModalRoute.of(home)!.canPop, isFalse);
  });

  testWidgets('Repeated About visits preserve original Home and scroll state',
      (tester) async {
    viewport(tester, const Size(320, 420));
    await launch(tester);
    final home = tester.element(find.byType(HomeScreen));
    final scrollFinder = find.descendant(
      of: find.byKey(const ValueKey('homeScroll')),
      matching: find.byType(Scrollable),
    );
    final scroll = tester.state<ScrollableState>(scrollFinder);
    await tester.drag(find.byKey(const ValueKey('homeScroll')),
        const Offset(0, -140));
    await tester.pumpAndSettle();
    final offset = scroll.position.pixels;
    expect(offset, greaterThan(0));
    for (var i = 0; i < 2; i++) {
      await openDrawer(tester);
      await tapKey(tester, 'drawer:/about');
      if (i == 0) {
        await openDrawer(tester);
        await tapKey(tester, 'drawer:/');
      } else {
        await tapKey(tester, 'aboutGoHome');
      }
      expect(tester.element(find.byType(HomeScreen)), same(home));
      expect(tester.state<ScrollableState>(scrollFinder), same(scroll));
      expect(scroll.position.pixels, closeTo(offset, 0.1));
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Android-style back from About returns to Home', (tester) async {
    await launch(tester);
    final home = tester.element(find.byType(HomeScreen));
    await openDrawer(tester);
    await tapKey(tester, 'drawer:/about');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(tester.element(find.byType(HomeScreen)), same(home));
  });

  testWidgets('Profile and About remain usable on narrow phone', (tester) async {
    viewport(tester, const Size(320, 568));
    await launch(tester);
    await tapKey(tester, 'openProfile');
    expect(find.byKey(const ValueKey('profileScroll')), findsOneWidget);
    await tapKey(tester, 'profileGoHome');
    await openDrawer(tester);
    await tapKey(tester, 'drawer:/about');
    expect(find.byKey(const ValueKey('aboutScroll')), findsOneWidget);
    await tapKey(tester, 'aboutGoHome');
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Short viewport and large text keep navigation reachable',
      (tester) async {
    viewport(tester, const Size(568, 260));
    tester.platformDispatcher.textScaleFactorTestValue = 2.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await launch(tester);
    await tapKey(tester, 'openProfile');
    await tapKey(tester, 'profileGoHome');
    await openDrawer(tester);
    await tapKey(tester, 'drawer:/about');
    await tapKey(tester, 'aboutGoHome');
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Wide Home stays centered and within content width',
      (tester) async {
    viewport(tester, const Size(1200, 800));
    await launch(tester);
    final button = tester.getRect(find.byKey(const ValueKey('openProfile')));
    expect(button.width, lessThanOrEqualTo(640));
    expect(button.center.dx, closeTo(600, 1));
    expect(tester.takeException(), isNull);
  });
}
