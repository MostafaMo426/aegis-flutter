import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/aegis_colors.dart';

/// The persistent bottom-navigation shell. Per the Navigation and Routing
/// Specification §5, the full app has exactly 5 phone tabs (Dashboard,
/// Mission, Operator, Knowledge, Settings). This MVP slice implements the
/// destinations that actually exist yet -- Dashboard, Mission, Court
/// (standing in for the not-yet-built Operator hub), Identity, and
/// Settings -- as a genuine subset, not a redesign of that eventual
/// 5-tab structure.
class AppShell extends StatelessWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  /// `matchPrefix` is deliberately distinct from `path`: Identity's tab
  /// should stay highlighted whether the user is on
  /// /identity/nonnegotiables or /identity/alterego, but tapping the tab
  /// itself should always land on the nonnegotiables screen specifically.
  static const _tabs = [
    (icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard, label: 'Dashboard', path: '/dashboard', matchPrefix: '/dashboard'),
    (icon: Icons.flag_outlined, selectedIcon: Icons.flag, label: 'Mission', path: '/mission', matchPrefix: '/mission'),
    (icon: Icons.gavel_outlined, selectedIcon: Icons.gavel, label: 'Court', path: '/court', matchPrefix: '/court'),
    (icon: Icons.person_outline, selectedIcon: Icons.person, label: 'Identity', path: '/identity/nonnegotiables', matchPrefix: '/identity'),
    (icon: Icons.settings_outlined, selectedIcon: Icons.settings, label: 'Settings', path: '/settings', matchPrefix: '/settings'),
  ];

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    for (var i = 0; i < _tabs.length; i++) {
      if (location.startsWith(_tabs[i].matchPrefix)) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _currentIndex(context);

    return Scaffold(
      body: SafeArea(child: child),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        backgroundColor: AegisColors.bgSidebar,
        onDestinationSelected: (index) => context.go(_tabs[index].path),
        destinations: [
          for (final tab in _tabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(tab.selectedIcon),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}
