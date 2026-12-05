import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_bottom_nav_bar.dart';

/// The five main tabs (spec §51): Sales, Costs, Menu, Insights, Profile.
/// The app opens on Sales (Today).
/// Content scrolls behind the floating bar (`extendBody`), so each tab pads
/// its scroll view by [AppBottomNavBar.totalHeight]. Each tab draws its own
/// header (`AppScreenHeader`); the shell has no app bar.
class MainScreen extends StatelessWidget {
  const MainScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _items = [
    AppBottomNavItem(label: 'Sales', icon: AppIcons.navSales),
    AppBottomNavItem(label: 'Costs', icon: AppIcons.navCosts),
    AppBottomNavItem(label: 'Menu', icon: AppIcons.navMenu),
    AppBottomNavItem(label: 'Insights', icon: AppIcons.navInsights),
    AppBottomNavItem(label: 'Profile', icon: AppIcons.navProfile),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(
        items: _items,
        currentIndex: navigationShell.currentIndex,
        // Tapping the current tab again returns it to its first screen.
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}
