import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'placeholder_screen.dart';
import '../constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Дом',
      navItem: AppConstants.navItems[0],
    );
  }
}
