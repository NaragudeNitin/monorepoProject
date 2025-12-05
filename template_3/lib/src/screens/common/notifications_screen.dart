import 'dart:async';
import 'package:flutter/material.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/theme/theme_handler.dart';
import 'package:fx_components/fx_components.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final NotificationHelper _helper = NotificationHelper();
  final List<_NotificationView> _notifications = <_NotificationView>[];
  StreamSubscription? _notificationSubscription;

  @override
  void initState() {
    super.initState();
    // Note: Template 3 doesn't use NotificationBase, so we can't reset count here
    // If needed, implement similar pattern as template_1 and template_2
    _notificationSubscription = _helper.notifications.listen((n) {
      if (mounted) {
        setState(() {
          _notifications.insert(
              0,
              _NotificationView(
                title: (n.title),
                body: (n.body),
                isPush: true,
                timestamp: n.timestamp ?? DateTime.now(),
              ));
        });
      }
    });
  }

  @override
  void dispose() {
    _notificationSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isInitialized = _helper.isInitialized;
    final themeData = ThemeHandler.currentTheme;

    return Scaffold(
      backgroundColor: themeData.backgroundColor,
      appBar: AppBar(
        title: const FxText('Notifications'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: () => setState(() => _notifications.clear()),
            tooltip: 'Clear',
          ),
        ],
      ),
      body: Column(
        children: [
          if (!isInitialized)
            Builder(
              builder: (context) {
                final theme = ThemeHandler.currentTheme;
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  color: theme.primaryColor.withOpacity(0.1),
                  child: FxText(
                    'Notifications are initializing...',
                    color: theme.primaryColor,
                  ),
                );
              },
            ),
          Expanded(
            child: _notifications.isEmpty
                ? const Center(child: FxText('No notifications yet'))
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: _notifications.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final n = _notifications[i];
                      return ListTile(
                        leading: Icon(
                          n.isPush
                              ? Icons.notifications_active_outlined
                              : Icons.mark_chat_unread_outlined,
                        ),
                        title: FxText(n.title.isEmpty ? '(no title)' : n.title),
                        subtitle: FxText(n.body.isEmpty ? '(no body)' : n.body),
                        trailing: FxText.caption(
                          (n.timestamp)
                              .toLocal()
                              .toIso8601String()
                              .substring(11, 19),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _NotificationView {
  final String title;
  final String body;
  final bool isPush;
  final DateTime timestamp;

  _NotificationView({
    required this.title,
    required this.body,
    required this.isPush,
    required this.timestamp,
  });
}
