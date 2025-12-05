import 'package:flutter/material.dart';
import 'package:core_app/src/theme/theme_handler.dart';
import 'package:fx_components/fx_components.dart';
import 'package:core_app/core_app.dart' show FontCore;

/// A widget that displays a notification badge with count on top of a child widget
/// Shows badge only when count > 0
/// Displays "99+" for counts greater than 99
class NotificationBadge extends StatelessWidget {
  final Widget child;
  final int count;
  final Color? badgeColor;
  final Color? textColor;
  final bool showZero;

  const NotificationBadge({
    super.key,
    required this.child,
    required this.count,
    this.badgeColor,
    this.textColor,
    this.showZero = false,
  });

  @override
  Widget build(BuildContext context) {
    final displayCount = count > 99 ? 99 : count;
    final shouldShow = showZero ? true : count > 0;

    final theme = ThemeHandler.currentTheme;
    final headingColor = theme.headingColor;
    final buttonTextColor = theme.buttonTextColor;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (shouldShow)
          Positioned(
            right: -4,
            top: -4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: badgeColor ??
                    Colors.red, // Keep red for notifications as it's semantic
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: headingColor.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              constraints: const BoxConstraints(
                minWidth: 18,
                minHeight: 18,
              ),
              child: Center(
                child: FxText(
                  count > 99 ? '99+' : displayCount.toString(),
                  color: textColor ?? buttonTextColor,
                  size: 10,
                  weight: FontWeight.bold,
                  align: TextAlign.center,
                  style: FontCore.bodyStyle(),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
