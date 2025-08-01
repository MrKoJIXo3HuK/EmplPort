import 'dart:io' show Platform;
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'navigation/adaptive_nav.dart';
import 'constants.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Определение текущей темы (светлая/темная)
  bool get isDarkTheme {
    final brightness = WidgetsBinding.instance.window.platformBrightness;
    return brightness == Brightness.dark;
  }

  @override
  Widget build(BuildContext context) {
    // Для Cupertino стиля (iOS)
    if (AppConstants.isCupertinoStyle) {
      return CupertinoApp(
        title: 'Адаптивная Навигация',
        theme: CupertinoThemeData(
          brightness: isDarkTheme ? Brightness.dark : Brightness.light,
          primaryColor: Colors.blue,
          scaffoldBackgroundColor: isDarkTheme
              ? CupertinoColors.darkBackgroundGray
              : CupertinoColors.extraLightBackgroundGray,
          barBackgroundColor: isDarkTheme
              ? CupertinoColors.darkBackgroundGray
              : CupertinoColors.extraLightBackgroundGray,
          textTheme: CupertinoTextThemeData(
            textStyle: TextStyle(
              color: isDarkTheme ? Colors.white : Colors.black,
            ),
          ),
        ),
        home: const AdaptiveNavScreen(),
        debugShowCheckedModeBanner: false,
      );
    }
    // Для Material (Android, Web, Desktop)
    else {
      return MaterialApp(
        title: 'Адаптивная Навигация',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.dark,
          ),
        ),
        themeMode: ThemeMode.system,
        home: const AdaptiveNavScreen(),
        debugShowCheckedModeBanner: false,
      );
    }
  }
}
