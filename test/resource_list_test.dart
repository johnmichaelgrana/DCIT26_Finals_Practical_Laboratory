import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_companion_finals/data/campus_resources.dart';
import 'package:campus_companion_finals/main.dart';
import 'package:campus_companion_finals/theme/app_style.dart';
import 'package:campus_companion_finals/widgets/resource_card.dart';

void viewport(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> launch(WidgetTester tester) async {
  await tester.pumpWidget(const CampusCompanionApp());
  await tester.pumpAndSettle();
}

Finder get homeScroll => find.byKey(const ValueKey('homeScroll'));

Future<void> reveal(WidgetTester tester, String id) async {
  await tester.ensureVisible(find.byKey(ValueKey(id)));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Home renders one card per resource with the correct data',
      (tester) async {
    await launch(tester);
    expect(find.text('Campus Resources'), findsOneWidget);
    expect(find.byType(ResourceCard), findsNWidgets(3));
    for (final resource in campusResources) {
      final card = find.byKey(ValueKey(resource.id));
      expect(tester.widget<ResourceCard>(card).resource, same(resource));
      for (final label in [resource.title, resource.id,
        'Rating: ${resource.rating.toStringAsFixed(1)} / 5']) {
        expect(find.descendant(of: card, matching: find.text(label)),
            findsOneWidget);
      }
    }
    expect(find.text('Illustrative campus resource data and ratings.'),
        findsOneWidget);
  });

  testWidgets('Resource cards share the existing Home vertical scroll',
      (tester) async {
    viewport(tester, const Size(320, 568));
    await launch(tester);
    final scrollable = find.descendant(
      of: homeScroll,
      matching: find.byType(Scrollable),
    );
    expect(scrollable, findsOneWidget);
    final state = tester.state<ScrollableState>(scrollable);
    expect(state.position.maxScrollExtent, greaterThan(0));
    await reveal(tester, 'RES-003');
    expect(state.position.pixels, greaterThan(0));
    final cardRect = tester.getRect(find.byKey(const ValueKey('RES-003')));
    expect(tester.getRect(homeScroll).overlaps(cardRect), isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('All resource cards expose selectable InkWell targets',
      (tester) async {
    await launch(tester);
    for (final resource in campusResources) {
      final card = find.byKey(ValueKey(resource.id));
      final target = find.descendant(of: card, matching: find.byType(InkWell));
      expect(target, findsOneWidget);
      expect(tester.widget<InkWell>(target).onTap, isNotNull);
      expect(find.descendant(of: card,
          matching: find.byIcon(Icons.chevron_right)), findsOneWidget);
    }
  });

  testWidgets('Resources remain readable on a narrow phone with large text',
      (tester) async {
    viewport(tester, const Size(320, 568));
    tester.platformDispatcher.textScaleFactorTestValue = 2.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await launch(tester);
    for (final resource in campusResources) {
      await reveal(tester, resource.id);
      final rect = tester.getRect(find.byKey(ValueKey(resource.id)));
      expect(rect.left, greaterThanOrEqualTo(0));
      expect(rect.right, lessThanOrEqualTo(320));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('Resource cards stay centered on wide displays', (tester) async {
    viewport(tester, const Size(1200, 800));
    await launch(tester);
    for (final resource in campusResources) {
      final rect = tester.getRect(find.byKey(ValueKey(resource.id)));
      expect(rect.width, lessThanOrEqualTo(AppStyle.maxContentWidth));
      expect(rect.center.dx, closeTo(600, 1));
    }
    expect(tester.takeException(), isNull);
  });
}
