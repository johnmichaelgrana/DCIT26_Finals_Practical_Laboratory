import 'package:flutter/material.dart';

import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_style.dart';

void main() => runApp(const CampusCompanionApp());

class CampusCompanionApp extends StatelessWidget {
  const CampusCompanionApp({super.key});

  static const String title = 'Campus Companion: Connected Campus Hub';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: false,
      theme: AppStyle.lightTheme(),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}
