import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../constants.dart';

class SideNavBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final bool isExpanded;
  final VoidCallback toggleExpanded;

  const SideNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.isExpanded,
    required this.toggleExpanded,
  });

  @override
  State<SideNavBar> createState() => _SideNavBarState();
}

class _SideNavBarState extends State<SideNavBar> {
  @override
  Widget build(BuildContext context) {
    final width = widget.isExpanded
        ? AppConstants.expandedNavWidth
        : AppConstants.compactNavWidth;

    return AnimatedContainer(
      duration: AppConstants.navAnimationDuration,
      width: width,
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border:
            Border(right: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: _buildNavItems(context),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = Theme.of(context).colorScheme.onSurface;

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: widget.isExpanded
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.center,
        children: [
          if (widget.isExpanded) ...[
            Text(
              'Меню',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            IconButton(
              icon: Icon(
                AppConstants.isCupertinoStyle
                    ? Icons.arrow_back_ios
                    : Icons.menu_open,
                size: 20,
                color: color,
              ),
              onPressed: widget.toggleExpanded,
              tooltip: 'Свернуть меню',
            ),
          ] else ...[
            IconButton(
              icon: Icon(
                AppConstants.isCupertinoStyle
                    ? Icons.arrow_forward_ios
                    : Icons.menu,
                color: color,
              ),
              onPressed: widget.toggleExpanded,
              tooltip: 'Развернуть меню',
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildNavItems(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 20),
      itemCount: AppConstants.navItems.length,
      itemBuilder: (context, index) {
        final item = AppConstants.navItems[index];
        return _buildNavItem(context, index: index, item: item);
      },
    );
  }

  Widget _buildNavItem(BuildContext context,
      {required int index, required NavItem item}) {
    final isSelected = index == widget.currentIndex;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    final bgColor = isSelected
        ? (isDark
            ? colorScheme.primary.withOpacity(0.2)
            : colorScheme.primary.withOpacity(0.1))
        : Colors.transparent;

    final textColor = isSelected
        ? colorScheme.primary
        : colorScheme.onSurface.withOpacity(0.8);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => widget.onTap(index),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            leading: Icon(
              item.platformIcon,
              color: textColor,
            ),
            title: widget.isExpanded
                ? Text(
                    item.title,
                    style: TextStyle(
                      color: textColor,
                      fontWeight:
                          isSelected ? FontWeight.w500 : FontWeight.normal,
                    ),
                  )
                : null,
            minLeadingWidth: 0,
            horizontalTitleGap: 12,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          ),
        ),
      ),
    );
  }
}
