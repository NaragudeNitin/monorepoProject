import 'package:core_app/src/theme/theme_handler.dart';
import 'package:flutter/material.dart';
import 'package:fx_components/fx_components.dart';
import 'package:get/get.dart';
import 'package:main_app/main_app.dart';

class CustomListView extends StatelessWidget {
  final RxList<dynamic> notifications; // RxList from GetX
  final Widget Function(BuildContext, dynamic) notificationCardBuilder;

  const CustomListView({
    required this.notifications,
    required this.notificationCardBuilder, // Pass the builder as a parameter
  });

  @override
  Widget build(BuildContext context) {
    return SafeObx(() {
      if (notifications.isEmpty) {
        return SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: ThemeHandler.currentTheme.primaryColor
                        .withValues(alpha: 0.05),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.notifications_none_rounded,
                    size: 64,
                    color: ThemeHandler.currentTheme.primaryColor
                        .withValues(alpha: 0.5),
                  ),
                ),
                const SizedBox(height: 24),
                FxText(
                  'No notifications yet',
                  size: 18,
                  weight: FontWeight.w500,
                  color: ThemeHandler.currentTheme.headingColor,
                ),
                const SizedBox(height: 8),
                FxText(
                  'You\'ll see notifications here when they arrive',
                  size: 14,
                  color: ThemeHandler.currentTheme.bodyTextColor,
                  align: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }

      return SliverPadding(
        padding: const EdgeInsets.all(16),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final notification = notifications[index];
              // Use the builder to display each notification
              return notificationCardBuilder(context, notification);
            },
            childCount: notifications.length,
          ),
        ),
      );
    });
  }
}
