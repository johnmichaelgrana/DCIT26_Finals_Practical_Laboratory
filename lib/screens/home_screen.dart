import 'package:flutter/material.dart';

import '../data/student_data.dart';
import '../theme/app_style.dart';

// Phase 4 foundation: feature sections and navigation follow in later phases.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Companion')),
      body: SafeArea(
        child: SingleChildScrollView(
          key: const ValueKey('homeScroll'),
          padding: const EdgeInsets.fromLTRB(
            AppStyle.pagePadding, 20, AppStyle.pagePadding, 28,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppStyle.maxContentWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: AppStyle.panel(color: AppStyle.paleGreen),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'CONNECTED CAMPUS HUB',
                          style: TextStyle(
                            color: AppStyle.muted,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Welcome, ${StudentData.firstName}!',
                          style: AppStyle.welcomeTitle,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Explore campus resources and discover your '
                          'connected campus community.',
                          style: AppStyle.body,
                        ),
                      ],
                    ),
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
