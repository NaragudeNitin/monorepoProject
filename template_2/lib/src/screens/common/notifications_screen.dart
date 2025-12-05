import 'dart:core';
import 'package:core_app/core_app.dart';
import 'package:flutter/material.dart';
import 'package:main_app/main_app.dart';
import 'package:template_1/src/widgets/safe_notification_tile.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:core_app/core_app.dart' as h;
import 'package:fx_components/fx_components.dart';

@an.Notification()
class NotificationsScreen extends h.NotificationBase {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.controller.resetUnreadCount();
        widget.controller.markNeedsBuild();
      }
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
            SliverToBoxAdapter(
              child: SafeObx(() {
                if (!widget.controller.isInitialized.value) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    color: theme.primaryColor.withValues(alpha: 0.1),
                    child: FxText(
                      'Notifications are initializing...',
                      color: theme.primaryColor,
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
            ),

            // SafeObx(() {
            //   final notifications = widget.controller.notifications;
            //   if (notifications.isEmpty) {
            //     return Padding(
            //       padding: const EdgeInsets.all(32.0),
            //       child: Center(
            //         child: Column(
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           crossAxisAlignment: CrossAxisAlignment.center,
            //           children: [
            //             SizedBox(
            //                 height: MediaQuery.sizeOf(context).width > 600
            //                     ? MediaQuery.sizeOf(context).height * 0.3
            //                     : 32),
            //             Icon(Icons.notifications_none,
            //                 size: 64,
            //                 color: Theme.of(context).colorScheme.onSurface),
            //             const SizedBox(height: 16),
            //             Text(
            //               'No notifications yet',
            //               style: Theme.of(context)
            //                   .textTheme
            //                   .bodyLarge
            //                   ?.copyWith(
            //                       color:
            //                           Theme.of(context).colorScheme.onSurface),
            //             ),
            //           ],
            //         ),
            //       ),
            //     );
            //   }
            //   return Column(
            //     children: notifications.map((n) {
            //       return SafeNotificationTile(
            //         notification: n,
            //         controller: widget.controller,
            //       );
            //     }).toList(),
            //   );
            // }),
            SliverPadding(
              padding: const EdgeInsets.all(0),
              sliver: CustomListView(
                notifications: widget.controller.notifications,
                notificationCardBuilder: (context, notification) {
                  return SafeNotificationTile(
                    notification: notification,
                    controller: widget.controller,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}






















/* 
Add this when you want to go back to the home screen using the navigation controller
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {
      //     final homePath =
      //         h.NavigationController.instance.getPath('home') ?? '/home';
      //     context.go(homePath);
      //   },
      //   icon: const Icon(Icons.home_outlined),
      //   label: const Text('Go Home'),
      // ),
 */