import 'package:flutter/material.dart';

import '../theme/app_style.dart';

// All five screens share one safe, scrollable and width-constrained body.
// Each route keeps its own scroll key and its existing page spacing.
class CampusPageBody extends StatelessWidget {
  const CampusPageBody({
    super.key,
    required this.scrollKey,
    required this.children,
    this.padding = const EdgeInsets.all(AppStyle.pagePadding),
  });

  final Key scrollKey;
  final List<Widget> children;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        key: scrollKey,
        padding: padding,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppStyle.maxContentWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}
