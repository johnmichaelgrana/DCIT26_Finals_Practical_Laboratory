import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_companion_finals/data/campus_resources.dart';
import 'package:campus_companion_finals/models/campus_resource.dart';
import 'package:campus_companion_finals/screens/home_screen.dart';
import 'package:campus_companion_finals/screens/resource_detail_screen.dart';
import 'package:campus_companion_finals/theme/app_style.dart';

import 'support/test_app.dart';

Finder get homeScroll => find.byKey(const ValueKey('homeScroll'));
Finder get detailScroll => find.byKey(const ValueKey('resourceDetailScroll'));
Finder get backToResources => find.byKey(const ValueKey('resourceBack'));

void viewport(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> launch(WidgetTester tester) async {
  await tester.pumpWidget(testApp);
  await tester.pumpAndSettle();
}

Future<void> revealAndTap(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

void verifyDetails(WidgetTester tester, CampusResource resource) {
  final detail = find.byType(ResourceDetailScreen);
  expect(detail, findsOneWidget);
  expect(tester.widget<ResourceDetailScreen>(detail).resource, same(resource));
  expect(ModalRoute.of(tester.element(detail))!.canPop, isTrue);
  final rating = resource.rating.toStringAsFixed(1);
  for (final value in [resource.title, resource.id, resource.description,
    'Resource ID', 'Description', 'Rating', '$rating / 5', '$rating out of 5']) {
    expect(find.descendant(of: detail, matching: find.text(value)), findsOneWidget);
  }
  for (final other in campusResources.where((item) => item.id != resource.id)) {
    expect(find.descendant(of: detail, matching: find.text(other.id)), findsNothing);
    expect(find.descendant(of: detail, matching: find.text(other.description)),
        findsNothing);
  }
  expect(tester.takeException(), isNull);
}

void main() {
  // Each real list object is tested independently, including identity.
  for (final resource in campusResources) {
    testWidgets('${resource.id} opens its exact selected object and fields',
        (tester) async {
      await launch(tester);
      final home = tester.element(find.byType(HomeScreen));
      await revealAndTap(tester, find.byKey(ValueKey(resource.id)));
      verifyDetails(tester, resource);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(tester.element(find.byType(HomeScreen)), same(home));
      expect(find.byType(ResourceDetailScreen), findsNothing);
    });
  }

  testWidgets('Back to Resources preserves Home and the precise scroll offset',
      (tester) async {
    viewport(tester, const Size(320, 568));
    await launch(tester);
    final home = tester.element(find.byType(HomeScreen));
    final scrollFinder = find.descendant(
      of: homeScroll, matching: find.byType(Scrollable),
    );
    final scroll = tester.state<ScrollableState>(scrollFinder);
    final card = find.byKey(const ValueKey('RES-003'));
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    final offset = scroll.position.pixels;
    expect(offset, greaterThan(0));
    await tester.tap(card);
    await tester.pumpAndSettle();
    verifyDetails(tester, campusResources.last);
    await revealAndTap(tester, backToResources);
    expect(tester.element(find.byType(HomeScreen)), same(home));
    expect(tester.state<ScrollableState>(scrollFinder), same(scroll));
    expect(scroll.position.pixels, closeTo(offset, 0.1));
    expect(ModalRoute.of(home)!.canPop, isFalse);
  });

  testWidgets('Android back returns to Home; next selection is not stale',
      (tester) async {
    await launch(tester);
    final home = tester.element(find.byType(HomeScreen));
    for (final resource in campusResources.reversed) {
      await revealAndTap(tester, find.byKey(ValueKey(resource.id)));
      verifyDetails(tester, resource);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(tester.element(find.byType(HomeScreen)), same(home));
      expect(ModalRoute.of(home)!.canPop, isFalse);
    }
  });

  testWidgets('Narrow phone detail scroll exposes all fields and return action',
      (tester) async {
    viewport(tester, const Size(320, 568));
    await launch(tester);
    await revealAndTap(tester, find.byKey(const ValueKey('RES-001')));
    verifyDetails(tester, campusResources.first);
    expect(find.descendant(of: detailScroll, matching: find.byType(Scrollable)),
        findsOneWidget);
    await revealAndTap(tester, backToResources);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Short landscape with large text keeps details and back reachable',
      (tester) async {
    viewport(tester, const Size(568, 260));
    tester.platformDispatcher.textScaleFactorTestValue = 2.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await launch(tester);
    // A resource card can be taller than the viewport at 2.5x text.
    // Reveal its tappable title instead of assuming the card center is visible.
    await revealAndTap(tester, find.text(campusResources[1].title));
    verifyDetails(tester, campusResources[1]);
    await tester.ensureVisible(find.text(campusResources[1].description));
    await tester.pumpAndSettle();
    expect(tester.getRect(detailScroll).overlaps(
        tester.getRect(find.text(campusResources[1].description))), isTrue);
    await revealAndTap(tester, backToResources);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Wide detail remains centered and width-constrained', (tester) async {
    viewport(tester, const Size(1200, 800));
    await launch(tester);
    await revealAndTap(tester, find.byKey(const ValueKey('RES-003')));
    verifyDetails(tester, campusResources.last);
    final rect = tester.getRect(backToResources);
    expect(rect.width, lessThanOrEqualTo(AppStyle.maxContentWidth));
    expect(rect.center.dx, closeTo(600, 1));
    expect(tester.takeException(), isNull);
  });
}
