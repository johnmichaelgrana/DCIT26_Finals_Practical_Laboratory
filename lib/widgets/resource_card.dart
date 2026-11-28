import 'package:flutter/material.dart';

import '../models/campus_resource.dart';
import '../theme/app_style.dart';

// Presentation-only icon mapping, shared by list and detail screens.
IconData resourceIconFor(String id) {
  switch (id) {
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

// Lab 6: one selectable card for any supplied resource object.
class ResourceCard extends StatelessWidget {
  const ResourceCard({
    super.key,
    required this.resource,
    required this.onTap,
  });

  final CampusResource resource;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppStyle.panelRadius),
        side: const BorderSide(color: AppStyle.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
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
                  child: Icon(resourceIconFor(resource.id), color: AppStyle.green),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      resource.title,
                      style: AppStyle.cardTitle,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      resource.id,
                      style: AppStyle.caption,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const ExcludeSemantics(
                          child: Icon(Icons.star, size: 16, color: AppStyle.rating),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Rating: ${resource.rating.toStringAsFixed(1)} / 5',
                            style: AppStyle.caption,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              const ExcludeSemantics(
                child: Icon(Icons.chevron_right, color: AppStyle.green),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
