import 'package:flutter/material.dart';

import '../theme/app_style.dart';

// Lab 5: use a single root Navigator with Home and About named routes.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.currentRoute});

  final String currentRoute;

  void _go(BuildContext context, String route) {
    final navigator = Navigator.of(context);
    navigator.pop(); // Close the Drawer (local history), not the page.
    if (route == currentRoute) return;

    if (route == '/') {
      // Return to the original Home, preserving its element and community state.
      navigator.popUntil((entry) => entry.isFirst);
    } else {
      navigator.pushNamed<void>('/about');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // A flexible header avoids fixed-height clipping at large text sizes.
            Container(
              color: AppStyle.green,
              padding: const EdgeInsets.all(20),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppStyle.avatarGreen,
                    child: Icon(Icons.school, size: 30, color: AppStyle.green),
                  ),
                  SizedBox(height: 14),
                  Text('Campus Companion',
                      style: TextStyle(color: Colors.white, fontSize: 20,
                          fontWeight: FontWeight.w700)),
                  SizedBox(height: 4),
                  Text('Connected Campus Hub',
                      style: TextStyle(color: AppStyle.paleGreen)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Semantics(header: true, child: const Text('Navigation', style: AppStyle.label)),
            ),
            _entry(context, '/', 'Home', Icons.home_outlined),
            _entry(context, '/about', 'About', Icons.info_outline),
            const Divider(height: 24, indent: 16, endIndent: 16, color: AppStyle.line),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('DCIT 26 — Finals Practical\nLaboratory Activities 5–8',
                  style: TextStyle(color: AppStyle.muted, height: 1.5)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _entry(BuildContext context, String route, String label, IconData icon) {
    final selected = currentRoute == route;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        key: ValueKey('drawer:$route'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        selected: selected,
        selectedTileColor: AppStyle.paleGreen,
        selectedColor: AppStyle.green,
        iconColor: AppStyle.muted,
        textColor: AppStyle.ink,
        leading: Icon(icon, color: selected ? AppStyle.green : AppStyle.muted),
        minVerticalPadding: 12,
        title: Text(label, style: TextStyle(
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        )),
        trailing: selected ? const Icon(Icons.check) : null,
        onTap: () => _go(context, route),
      ),
    );
  }
}
