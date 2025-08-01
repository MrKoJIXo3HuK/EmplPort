import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../constants.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  final NavItem navItem;

  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.navItem,
  });

  @override
  Widget build(BuildContext context) {
    if (AppConstants.isCupertinoStyle) {
      return CupertinoPageScaffold(
        child: _buildContent(context),
      );
    } else {
      return Scaffold(
        body: _buildContent(context),
      );
    }
  }

  Widget _buildContent(BuildContext context) {
    final color = navItem.getThemeColor(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.grey[300] : Colors.grey[700];
    final secondaryTextColor = isDark ? Colors.grey[500] : Colors.grey[600];

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              navItem.platformIcon,
              size: 80,
              color: color,
            ),
            const SizedBox(height: 25),
            Text(
              title,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 25),
            Text(
              AppConstants.isCupertinoStyle
                  ? 'Раздел "$title" скоро будет доступен'
                  : 'Раздел "$title" в разработке',
              style: TextStyle(
                fontSize: 18,
                color: textColor,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                AppConstants.isCupertinoStyle
                    ? 'Мы работаем над созданием этого раздела. Спасибо за терпение!'
                    : 'Этот компонент демонстрирует адаптивную навигацию. '
                        'При увеличении ширины экрана меню перемещается в боковую панель.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: secondaryTextColor,
                ),
              ),
            ),
            const SizedBox(height: 30),
            if (isDark && AppConstants.isCupertinoStyle)
              const CupertinoActivityIndicator(radius: 16),
            if (!isDark && AppConstants.isCupertinoStyle)
              const CupertinoActivityIndicator(radius: 16, color: Colors.blue),
            if (!AppConstants.isCupertinoStyle)
              CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(color)),
          ],
        ),
      ),
    );
  }
}
