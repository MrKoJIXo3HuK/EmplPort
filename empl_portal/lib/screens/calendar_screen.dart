import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'placeholder_screen.dart';
import '../constants.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Почта',
      navItem: AppConstants.navItems[4],
    );
  }
}
