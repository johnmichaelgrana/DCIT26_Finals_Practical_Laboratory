import 'package:flutter/material.dart';

import '../models/campus_resource.dart';
import '../theme/app_style.dart';
import '../widgets/resource_card.dart';

// Lab 6: the selected object is passed through the constructor.
// This screen does not look up a resource or fetch new data.
class ResourceDetailScreen extends StatelessWidget {
  const ResourceDetailScreen({super.key, required this.resource});

  final CampusResource resource;

  @override
  Widget build(BuildContext context) {
    final rating = resource.rating.toStringAsFixed(1);
    return Scaffold(
      appBar: AppBar(title: const Text('Resource Detail')),
      body: SafeArea(
        child: SingleChildScrollView(
          key: const ValueKey('resourceDetailScroll'),
          padding: const EdgeInsets.all(AppStyle.pagePadding),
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
                      children: [
                        ExcludeSemantics(
                          child: Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              color: AppStyle.avatarGreen,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              resourceIconFor(resource.id),
                              size: 44,
                              color: AppStyle.green,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          resource.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppStyle.ink,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 6,
                          children: [
                            const ExcludeSemantics(
                              child: Icon(Icons.star, color: Color(0xFFA16C16)),
                            ),
                            Text('$rating / 5', style: AppStyle.body),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  Container(
                    decoration: AppStyle.panel(),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _field('Resource ID', resource.id),
                        const Divider(height: 24, color: AppStyle.line),
                        _field('Description', resource.description),
                        const Divider(height: 24, color: AppStyle.line),
                        _field('Rating', '$rating out of 5'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Illustrative campus resource data',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppStyle.muted, fontSize: 12),
                  ),
                  const SizedBox(height: AppStyle.sectionSpacing),
                  ElevatedButton(
                    key: const ValueKey('resourceBack'),
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Back to Resources'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppStyle.green,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(value, style: AppStyle.body),
      ],
    );
  }
}
