import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'placeholder_screen.dart';
import '../constants.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Задачи',
      navItem: AppConstants.navItems[3],
    );
  }
}
