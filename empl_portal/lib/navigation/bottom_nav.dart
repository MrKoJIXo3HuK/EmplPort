import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../constants.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (AppConstants.isCupertinoStyle) {
      return CupertinoTabBar(
        currentIndex: currentIndex,
        onTap: onTap,
        items: [
          for (final item in AppConstants.navItems)
            BottomNavigationBarItem(
              icon: Icon(item.cupertinoIcon),
              label: item.title,
            ),
        ],
      );
    } else {
      return NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTap,
        height: 70,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          for (final item in AppConstants.navItems)
            NavigationDestination(
              icon: Icon(item.icon),
              selectedIcon:
                  Icon(item.icon, color: Theme.of(context).colorScheme.primary),
              label: item.title,
            ),
        ],
      );
    }
  }
}
