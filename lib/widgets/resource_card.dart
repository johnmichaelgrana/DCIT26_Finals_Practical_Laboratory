import 'package:flutter/material.dart';

import '../models/campus_resource.dart';
import '../theme/app_style.dart';

// Lab 6: reusable presentation driven by a resource object.
// Cards are display-only in Phase 6; Phase 7 adds selection and navigation.
class ResourceCard extends StatelessWidget {
  const ResourceCard({super.key, required this.resource});

  final CampusResource resource;

  static const Color _ratingColor = Color(0xFFA16C16);

  IconData get _resourceIcon {
    switch (resource.id) {
      case 'RES-001':
        return Icons.local_library_outlined;
      case 'RES-002':
        return Icons.computer;
      case 'RES-003':
        return Icons.groups_outlined;
      default:
        return Icons.school_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppStyle.panel(),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppStyle.paleGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_resourceIcon, color: AppStyle.green),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  resource.title,
                  style: const TextStyle(
                    color: AppStyle.ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  resource.id,
                  style: const TextStyle(color: AppStyle.muted, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const ExcludeSemantics(
                      child: Icon(Icons.star, size: 16, color: _ratingColor),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Rating: ${resource.rating.toStringAsFixed(1)} / 5',
                        style: const TextStyle(color: AppStyle.muted, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
