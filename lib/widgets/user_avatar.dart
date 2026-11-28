import 'package:flutter/material.dart';

import '../theme/app_style.dart';

// Lab 7: network image loading is separate from the profile request state.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.url, this.radius = 48});

  final String url;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: url.isEmpty
            ? _fallback()
            : Image.network(
                url,
                fit: BoxFit.cover,
                semanticLabel: 'Generated community profile picture',
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return ColoredBox(
                    color: AppStyle.paleGreen,
                    child: Semantics(
                      label: 'Loading profile picture',
                      child: const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2,
                              color: AppStyle.green),
                        ),
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) => _fallback(),
              ),
      ),
    );
  }

  Widget _fallback() => ColoredBox(
        key: const ValueKey('avatarFallback'),
        color: AppStyle.avatarGreen,
        child: Semantics(
          label: 'Profile picture unavailable',
          image: true,
          child: const Center(child: ExcludeSemantics(child: Icon(Icons.person_outline,
              color: AppStyle.green, size: 40))),
        ),
      );
}
