import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:core_app/core_app.dart' as h;
import 'package:fx_components/fx_components.dart';

@an.Setting()
class SettingsScreen extends h.SettingBase {
  final SettingsController controller;

  const SettingsScreen({super.key, required this.controller});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  void _showInfo() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const FxText('Settings Info'),
        content: FxText('Refreshed ${widget.controller.getRefreshCount()} times'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const FxText('OK'))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.controller.tenantTheme.backgroundColor,
      appBar: AppBar(
        title: const FxText('Settings'),
        actions: [
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: widget.controller.onRefresh),
          IconButton(
              icon: const Icon(Icons.info_outline), onPressed: _showInfo),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.go('/notifications'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: widget.controller.onRefresh,
        child: ListView(
          children: [
            SwitchListTile(
              title: const FxText('Notifications'),
              value: widget.controller.notificationsEnabled.value,
              onChanged: widget.controller.toggleNotifications,
            ),
            ListTile(
              title: const FxText('Theme'),
              subtitle: FxText(widget.controller.themeName.value),
              trailing: DropdownButton<String>(
                value: widget.controller.themeName.value,
                onChanged: (v) => widget.controller
                    .updateTheme(v ?? widget.controller.themeName.value),
                items: const [
                  DropdownMenuItem(value: 'Light', child: FxText('Light')),
                  DropdownMenuItem(value: 'Dark', child: FxText('Dark')),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'settings_fab',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: FxText(widget.controller.saveSettings()))),
        child: const Icon(Icons.save),
      ),
    );
  }
}
