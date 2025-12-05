import 'package:flutter/material.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:core_app/core_app.dart' as h;
import 'package:fx_components/fx_components.dart';
import 'package:core_app/core_app.dart' show ThemeHandler, FontCore;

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
        title: FxText('Settings Info (T1)', style: FontCore.headingStyle()),
        content: FxText('Refreshed ${widget.controller.getRefreshCount()} times', style: FontCore.bodyStyle()),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: FxText('OK', style: FontCore.bodyStyle()))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.controller.tenantTheme.backgroundColor,
      body: Builder(
        builder: (context) {
          final theme = ThemeHandler.currentTheme;
          return Center(
            child: FxText(
              'Settings (T1)',
              color: theme.headingColor,
              size: 24,
              style: FontCore.headingStyle(),
            ),
          );
        },
      ),
      // floatingActionButton: FloatingActionButton(
      //   heroTag: 'settings_fab',
      //   onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(content: Text(widget.controller.saveSettings()))),
      //   child: const Icon(Icons.save),
      // ),
    );
  }
}
