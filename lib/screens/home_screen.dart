import 'package:flutter/material.dart';

import '../data/campus_resources.dart';
import '../data/student_data.dart';
import '../theme/app_style.dart';
import '../widgets/app_drawer.dart';
import '../widgets/community_profile_card.dart';
import '../widgets/resource_card.dart';
import 'profile_screen.dart';
import 'resource_detail_screen.dart';

// Lab 5: Home is the root route. Future feature sections share this scroll view.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.loadCommunityProfile,
    this.communityAvatarBuilder,
  });

  final RandomUserLoader? loadCommunityProfile;
  final Widget Function(String url)? communityAvatarBuilder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Companion')),
      drawer: const AppDrawer(currentRoute: '/'),
      body: SafeArea(
        child: SingleChildScrollView(
          key: const ValueKey('homeScroll'),
          padding: const EdgeInsets.fromLTRB(
            AppStyle.pagePadding,
            20,
            AppStyle.pagePadding,
            28,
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
                  const SizedBox(height: AppStyle.sectionSpacing),
                  const Text('My Profile', style: AppStyle.sectionTitle),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: AppStyle.panel(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: AppStyle.avatarGreen,
                              child: Icon(Icons.person, color: AppStyle.green,
                                  size: 32),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(StudentData.name,
                                      style: TextStyle(
                                        color: AppStyle.ink,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      )),
                                  SizedBox(height: 4),
                                  Text(StudentData.course,
                                      style: TextStyle(color: AppStyle.muted)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          key: const ValueKey('openProfile'),
                          onPressed: () {
                            Navigator.push<void>(
                              context,
                              MaterialPageRoute<void>(
                                builder: (context) => const ProfileScreen(),
                              ),
                            );
                          },
                          child: const Text('Open Profile'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  const Text('Campus Resources', style: AppStyle.sectionTitle),
                  const SizedBox(height: 8),
                  const Text(
                    'Explore facilities and student services.',
                    style: AppStyle.body,
                  ),
                  const SizedBox(height: 12),
                  // The three cards share Home's scroll view. A second
                  // vertical ListView would add an unnecessary scrollable.
                  for (final resource in campusResources) ...[
                    ResourceCard(
                      key: ValueKey(resource.id),
                      resource: resource,
                      onTap: () {
                        Navigator.push<void>(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => ResourceDetailScreen(
                              resource: resource,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                  ],
                  const Text(
                    'Illustrative campus resource data and ratings.',
                    style: TextStyle(color: AppStyle.muted, fontSize: 12),
                  ),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  const Text('Community Profile', style: AppStyle.sectionTitle),
                  const SizedBox(height: 8),
                  const Text('Discover a generated community member.',
                      style: AppStyle.body),
                  const SizedBox(height: 12),
                  CommunityProfileCard(
                    loadUser: loadCommunityProfile,
                    avatarBuilder: communityAvatarBuilder,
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
