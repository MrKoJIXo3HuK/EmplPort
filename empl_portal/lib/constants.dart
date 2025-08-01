import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppConstants {
  static const List<NavItem> navItems = [
    NavItem(
      title: 'Дом',
      icon: Icons.home,
      cupertinoIcon: Icons.home,
      color: Colors.blue,
      darkColor: Colors.lightBlueAccent,
    ),
    NavItem(
      title: 'Чат',
      icon: Icons.chat,
      cupertinoIcon: Icons.chat_bubble_outline,
      color: Colors.green,
      darkColor: Colors.lightGreenAccent,
    ),
    NavItem(
      title: 'Календарь',
      icon: Icons.calendar_today,
      cupertinoIcon: Icons.calendar_today,
      color: Colors.orange,
      darkColor: Colors.orangeAccent,
    ),
    NavItem(
      title: 'Задачи',
      icon: Icons.task,
      cupertinoIcon: Icons.checklist,
      color: Colors.purple,
      darkColor: Colors.purpleAccent,
    ),
    NavItem(
      title: 'Почта',
      icon: Icons.mail,
      cupertinoIcon: Icons.email,
      color: Colors.red,
      darkColor: Colors.redAccent,
    ),
  ];

  // Размеры экрана
  static const mobileBreakpoint = 600.0;

  // Размеры навигации
  static const compactNavWidth = 72.0;
  static const expandedNavWidth = 220.0;

  // Анимация
  static const navAnimationDuration = Duration(milliseconds: 300);

  // Проверка платформы
  static bool get isCupertinoStyle =>
      defaultTargetPlatform == TargetPlatform.iOS && !kIsWeb;
  static bool get isMaterial3Style => !isCupertinoStyle;
}

class NavItem {
  final String title;
  final IconData icon;
  final IconData cupertinoIcon;
  final Color color;
  final Color darkColor;

  const NavItem({
    required this.title,
    required this.icon,
    required this.cupertinoIcon,
    required this.color,
    this.darkColor = Colors.blueAccent,
  });

  IconData get platformIcon =>
      AppConstants.isCupertinoStyle ? cupertinoIcon : icon;

  Color getThemeColor(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.dark ? darkColor : color;
  }
}
