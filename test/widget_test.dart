import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_companion_finals/data/student_data.dart';
import 'package:campus_companion_finals/main.dart';
import 'package:campus_companion_finals/theme/app_style.dart';

void main() {
  test('Midterm sample student fields are preserved', () {
    expect(StudentData.name, 'Juan Dela Cruz');
    expect(StudentData.firstName, 'Juan');
    expect(StudentData.age, '21 years old');
    expect(StudentData.course, 'BSCS / 3rd Year / Section 1');
    expect(StudentData.about,
        'A Computer Science student interested in application development.');
    expect(StudentData.achievements,
        'Academic and programming project accomplishments.');
    expect(StudentData.skills,
        'Dart, Flutter, programming, communication and teamwork.');
  });

  test('Midterm design palette is preserved', () {
    expect(AppStyle.green, const Color(0xFF206B4B));
    expect(AppStyle.paleGreen, const Color(0xFFE4F1E9));
    expect(AppStyle.avatarGreen, const Color(0xFFC7E3D3));
    expect(AppStyle.background, const Color(0xFFF5F8F5));
    expect(AppStyle.ink, const Color(0xFF23362D));
    expect(AppStyle.muted, const Color(0xFF52665B));
    expect(AppStyle.line, const Color(0xFFDCE6DF));
    final theme = AppStyle.lightTheme();
    expect(theme.useMaterial3, isTrue);
    expect(theme.scaffoldBackgroundColor, AppStyle.background);
    expect(theme.colorScheme.primary, AppStyle.green);
    expect(theme.colorScheme.surface, Colors.white);
  });

  testWidgets('Foundation opens the branded Home screen', (tester) async {
    await tester.pumpWidget(const CampusCompanionApp());
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, CampusCompanionApp.title);
    expect(app.initialRoute, '/');
    expect(find.text('Campus Companion'), findsOneWidget);
    expect(find.text('CONNECTED CAMPUS HUB'), findsOneWidget);
    expect(find.text('Welcome, Juan!'), findsOneWidget);
    expect(find.byKey(const ValueKey('homeScroll')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Foundation remains scrollable on a narrow phone',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CampusCompanionApp());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('homeScroll')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
