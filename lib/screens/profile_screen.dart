import 'package:flutter/material.dart';

import '../theme/app_style.dart';
import '../widgets/student_profile.dart';

// Lab 5: pushed from Home, popped back to the same Home route.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          key: const ValueKey('profileScroll'),
          padding: const EdgeInsets.all(AppStyle.pagePadding),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppStyle.maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const StudentProfile(),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  ElevatedButton(
                    key: const ValueKey('profileGoHome'),
                    onPressed: () => Navigator.pop(context),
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
}
