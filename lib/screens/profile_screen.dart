import 'package:flutter/material.dart';

import '../theme/app_style.dart';
import '../widgets/campus_page_body.dart';
import '../widgets/student_profile.dart';

// Lab 5: pushed from Home, popped back to the same Home route.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppStyle.pageAppBar(context, 'My Profile'),
      body: CampusPageBody(
        scrollKey: const ValueKey('profileScroll'),
        children: [
          const StudentProfile(),
          const SizedBox(height: AppStyle.sectionSpacing),
          ElevatedButton(
            key: const ValueKey('profileGoHome'),
            onPressed: () => Navigator.pop(context),
            child: AppStyle.actionLabel('Go Home', Icons.home_outlined),
          ),
        ],
      ),
    );
  }
}
