import 'package:flutter/material.dart';

import '../theme/app_style.dart';
import '../widgets/campus_page_body.dart';
import '../widgets/app_drawer.dart';

// Lab 5: distinct named route, with Drawer and explicit return to Home.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppStyle.pageAppBar(context, 'About'),
      drawer: const AppDrawer(currentRoute: '/about'),
      body: CampusPageBody(
        scrollKey: const ValueKey('aboutScroll'),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppStyle.panel(color: AppStyle.paleGreen),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: AppStyle.avatarGreen,
                  child: Icon(Icons.school, size: 38, color: AppStyle.green),
                ),
                SizedBox(height: 12),
                Text('Campus Companion', style: AppStyle.welcomeTitle,
                    textAlign: TextAlign.center),
                SizedBox(height: 4),
                Text('Connected Campus Hub', textAlign: TextAlign.center,
                    style: TextStyle(color: AppStyle.muted)),
                SizedBox(height: 8),
                Text('DCIT 26 · Finals Practical',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppStyle.green, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: AppStyle.sectionSpacing),
          const CampusSectionHeading('About this application'),
          const SizedBox(height: 12),
          Container(
            decoration: AppStyle.panel(),
            padding: const EdgeInsets.all(16),
            child: const Text(
              'Campus Companion: Connected Campus Hub is a student-focused '
              'Flutter application designed to provide access to sample '
              'student information, campus resources and generated '
              'community profiles. It includes navigation, selectable '
              'campus resources with individual details, and generated '
              'community profiles with refresh, details and recoverable '
              'error states.',
              style: AppStyle.body,
            ),
          ),
          const SizedBox(height: AppStyle.sectionSpacing),
          const CampusSectionHeading('Laboratory Integration'),
          const SizedBox(height: 12),
          _laboratory('05', 'Navigation', Icons.alt_route),
          _laboratory('06', 'Passing Data', Icons.layers_outlined),
          _laboratory('07', 'Networking and API', Icons.language),
          _laboratory('08', 'Git and GitHub', Icons.code),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: AppStyle.panel(color: AppStyle.paleGreen),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CampusSectionHeading('Data notice'),
                SizedBox(height: 8),
                Text('Student information is fictional. Campus '
                    'resources are illustrative, and community profiles '
                    'use generated sample data, not verified identities.',
                    style: AppStyle.body),
              ],
            ),
          ),
          const SizedBox(height: AppStyle.sectionSpacing),
          ElevatedButton(
            key: const ValueKey('aboutGoHome'),
            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
            child: AppStyle.actionLabel('Go Home', Icons.home_outlined),
          ),
        ],
      ),
    );
  }

  Widget _laboratory(String number, String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppStyle.cardSpacing),
      padding: const EdgeInsets.all(12),
      decoration: AppStyle.panel(),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: AppStyle.paleGreen,
              child: Icon(icon, color: AppStyle.green)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Laboratory $number',
                    style: AppStyle.caption),
                const SizedBox(height: 4),
                Text(title, style: AppStyle.cardTitle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
