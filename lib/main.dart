import 'package:flutter/material.dart';

import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_style.dart';
import 'widgets/community_profile_card.dart';

void main() => runApp(const CampusCompanionApp());

class CampusCompanionApp extends StatelessWidget {
  const CampusCompanionApp({
    super.key,
    this.loadCommunityProfile,
    this.communityAvatarBuilder,
  });

  final RandomUserLoader? loadCommunityProfile;
  final Widget Function(String url)? communityAvatarBuilder;

  static const String title = 'Campus Companion: Connected Campus Hub';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: false,
      theme: AppStyle.lightTheme(),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(
          loadCommunityProfile: loadCommunityProfile,
          communityAvatarBuilder: communityAvatarBuilder,
        ),
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}
