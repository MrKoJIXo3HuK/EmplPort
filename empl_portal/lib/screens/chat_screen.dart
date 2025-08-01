import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'placeholder_screen.dart';
import '../constants.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Чат',
      navItem: AppConstants.navItems[2],
    );
  }
}
