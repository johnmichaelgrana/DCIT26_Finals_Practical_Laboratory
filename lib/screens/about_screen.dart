import 'package:flutter/material.dart';

import '../theme/app_style.dart';
import '../widgets/app_drawer.dart';

// Lab 5: distinct named route, with Drawer and explicit return to Home.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      drawer: const AppDrawer(currentRoute: '/about'),
      body: SafeArea(
        child: SingleChildScrollView(
          key: const ValueKey('aboutScroll'),
          padding: const EdgeInsets.all(AppStyle.pagePadding),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppStyle.maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  const Text('About this application', style: AppStyle.sectionTitle),
                  const SizedBox(height: 12),
                  Container(
                    decoration: AppStyle.panel(),
                    padding: const EdgeInsets.all(16),
                    child: const Text(
                      'Campus Companion: Connected Campus Hub is a student-focused '
                      'Flutter application designed to provide access to sample '
                      'student information, campus resources and generated '
                      'community profiles. This version includes navigation and '
                      'selectable campus resources with individual details, '
                      'and a generated community profile preview with refresh. '
                      'Community profile details follow in the next phase.',
                      style: AppStyle.body,
                    ),
                  ),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  const Text('Laboratory Integration', style: AppStyle.sectionTitle),
                  const SizedBox(height: 12),
                  _laboratory('05', 'Navigation', Icons.alt_route),
                  _laboratory('06', 'Passing Data', Icons.layers_outlined),
                  _laboratory('07', 'Networking and API', Icons.language),
                  _laboratory('08', 'Git and GitHub', Icons.code),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: AppStyle.panel(),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Data notice', style: TextStyle(color: AppStyle.green,
                            fontWeight: FontWeight.w700)),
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
                    child: const Text('Go Home'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _laboratory(String number, String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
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
                    style: const TextStyle(color: AppStyle.muted, fontSize: 12)),
                const SizedBox(height: 4),
                Text(title, style: AppStyle.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
