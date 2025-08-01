import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../constants.dart';
import 'bottom_nav.dart';
import 'side_nav.dart';
import '../screens/home_screen.dart';
import '../screens/chat_screen.dart';
import '../screens/calendar_screen.dart';
import '../screens/tasks_screen.dart';
import '../screens/mail_screen.dart';

class AdaptiveNavScreen extends StatefulWidget {
  const AdaptiveNavScreen({super.key});

  @override
  State<AdaptiveNavScreen> createState() => _AdaptiveNavScreenState();
}

class _AdaptiveNavScreenState extends State<AdaptiveNavScreen> {
  int _currentIndex = 0;
  bool _isExpanded = true;

  final List<Widget> _screens = const [
    HomeScreen(),
    ChatScreen(),
    CalendarScreen(),
    TasksScreen(),
    MailScreen(),
  ];

  void _toggleNavSize() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop =
        MediaQuery.of(context).size.width > AppConstants.mobileBreakpoint;

    if (isDesktop) {
      return _buildDesktopLayout();
    } else {
      return _buildMobileLayout();
    }
  }

  Widget _buildDesktopLayout() {
    return Scaffold(
      body: Row(
        children: [
          SideNavBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            isExpanded: _isExpanded,
            toggleExpanded: _toggleNavSize,
          ),
          Expanded(child: _screens[_currentIndex]),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    if (AppConstants.isCupertinoStyle) {
      return CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: Theme.of(context).brightness == Brightness.dark
              ? CupertinoColors.darkBackgroundGray
              : CupertinoColors.extraLightBackgroundGray,
          items: [
            for (final item in AppConstants.navItems)
              BottomNavigationBarItem(
                icon: Icon(item.platformIcon),
                label: item.title,
              ),
          ],
        ),
        tabBuilder: (context, index) {
          return CupertinoPageScaffold(
            navigationBar: CupertinoNavigationBar(
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? CupertinoColors.darkBackgroundGray
                  : CupertinoColors.extraLightBackgroundGray,
              middle: Text(
                AppConstants.navItems[index].title,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ),
            child: _screens[index],
          );
        },
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: Text(AppConstants.navItems[_currentIndex].title)),
        body: _screens[_currentIndex],
        bottomNavigationBar: BottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
        ),
      );
    }
  }
}
