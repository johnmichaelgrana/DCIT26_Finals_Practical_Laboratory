import 'package:flutter/material.dart';

import '../models/random_user.dart';
import '../theme/app_style.dart';
import '../widgets/user_avatar.dart';

// Lab 7: receive the exact selected user; this screen never fetches a profile.
class CommunityProfileScreen extends StatelessWidget {
  const CommunityProfileScreen({
    super.key,
    required this.user,
    this.avatarBuilder,
  });

  final RandomUser user;
  // Tests may supply a local avatar instead of downloading a picture.
  final Widget Function(String url)? avatarBuilder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Community Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          key: const ValueKey('communityDetailScroll'),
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
                    child: Column(
                      children: [
                        avatarBuilder?.call(user.pictureUrl) ??
                            UserAvatar(url: user.pictureUrl, radius: 56),
                        const SizedBox(height: 16),
                        Text(
                          user.fullName,
                          key: const ValueKey('communityDetailName'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: AppStyle.ink,
                              fontSize: 22, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        const Text('Generated sample profile',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppStyle.muted, fontSize: 12)),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  _section('Contact Information', [
                    _field('Email', user.email, Icons.email_outlined),
                    _field('Phone', user.phone, Icons.phone_outlined),
                  ]),
                  const SizedBox(height: 12),
                  _section('Location', [
                    _field('City', user.city, Icons.location_on_outlined),
                    _field('Country', user.country, Icons.language),
                  ]),
                  const SizedBox(height: 12),
                  _section('Account Information', [
                    _field('Username', user.username, Icons.person_outline),
                    _field('UUID', user.uuid, Icons.fingerprint),
                  ]),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  Container(
                    decoration: AppStyle.panel(color: AppStyle.paleGreen),
                    padding: const EdgeInsets.all(16),
                    child: const Text(
                      'This profile contains generated sample data and does '
                      'not represent a verified real person.',
                      style: AppStyle.body,
                    ),
                  ),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  ElevatedButton(
                    key: const ValueKey('communityDetailBack'),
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

  Widget _section(String title, List<Widget> fields) => Container(
        decoration: AppStyle.panel(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: AppStyle.sectionTitle),
            for (final field in fields) ...[
              const Divider(height: 24, color: AppStyle.line),
              field,
            ],
          ],
        ),
      );

  Widget _field(String label, String value, IconData icon) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(child: Icon(icon, color: AppStyle.green)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: AppStyle.muted,
                    fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(value.trim().isEmpty ? 'Not provided' : value,
                    key: ValueKey('communityDetail$label'),
                    softWrap: true, style: AppStyle.body),
              ],
            ),
          ),
        ],
      );
}
