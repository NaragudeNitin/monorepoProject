import 'package:flutter/material.dart';
import 'package:core_app/core_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:main_app/main_app.dart';
import 'package:template_2/src/screens/widgets/notification_card.dart';
import 'package:fx_components/fx_components.dart';

@an.Notification()
class NotificationsScreen extends NotificationBase {
  NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller.resetUnreadCount();
      widget.controller.markNeedsBuild();
      widget.controller.addDummyNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeHandler.currentTheme;

    return Scaffold(
      backgroundColor: theme.backgroundColor,
      body: RefreshIndicator(
        onRefresh: widget.controller.onRefresh,
        child: CustomScrollView(
          slivers: [
            // Header section
            SliverToBoxAdapter(
              child: SafeObx(() {
                if (!widget.controller.isInitialized.value) {
                  return Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: theme.primaryColor.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: theme.primaryColor,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FxText(
                            'Notifications are initializing...',
                            color: theme.primaryColor,
                            size: 14,
                            style: FontCore.bodyStyle(),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
            ),

            // Notifications list
            CustomListView(
              notifications: widget.controller.notifications,
              notificationCardBuilder: (context, notification) {
                return NotificationCard(
                  notification: notification,
                  controller: widget.controller,
                  theme: ThemeHandler.currentTheme,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/* 
Add this when you want to go back to the home screen using the navigation controller
 floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/home'),
        icon: const Icon(Icons.home_outlined),
        label: const Text('Go Home'),
        backgroundColor: theme.primaryColor,
        foregroundColor: theme.buttonTextColor,
      ),
 */
