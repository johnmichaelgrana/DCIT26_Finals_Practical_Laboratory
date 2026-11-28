import 'package:flutter/material.dart';

import '../theme/app_style.dart';

// Lab 7: network image loading is separate from the profile request state.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.url, this.radius = 48});

  final String url;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Generated community profile picture',
      image: true,
      child: ClipOval(
        child: SizedBox(
          width: radius * 2,
          height: radius * 2,
          child: url.isEmpty
              ? _fallback()
              : Image.network(
                  url,
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const ColoredBox(
                      color: AppStyle.paleGreen,
                      child: Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => _fallback(),
                ),
        ),
      ),
    );
  }

  Widget _fallback() => const ColoredBox(
        key: ValueKey('avatarFallback'),
        color: AppStyle.avatarGreen,
        child: Center(child: Icon(Icons.person, color: AppStyle.green, size: 40)),
      );
}
