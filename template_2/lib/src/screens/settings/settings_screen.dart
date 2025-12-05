import 'package:core_app/core_app.dart';
import 'package:flutter/material.dart';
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
        title: FxText('Settings Info • T2', style: FontCore.headingStyle()),
        content: FxText(
            'Refreshed ${widget.controller.getRefreshCount()} times',
            style: FontCore.bodyStyle()),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: FxText('OK', style: FontCore.bodyStyle()))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeController = TenantThemeControllerProvider.maybeOf(context);
    final theme = ThemeHandler.currentTheme;
    final backgroundColor = theme.backgroundColor;
    final headingColor = theme.headingColor;
    final isSunsetTheme =
        themeController?.currentAssetPath == TenantThemeAssets.sunsetTheme;
    final isLoadingTheme = themeController?.isLoading ?? false;
    final socialLinks = theme.socialLinks;
    final brandColors = theme.brandColors;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          FilledButton.icon(
            onPressed: (themeController == null || isLoadingTheme)
                ? null
                : () async {
                    final target = isSunsetTheme
                        ? TenantThemeAssets.defaultTheme
                        : TenantThemeAssets.sunsetTheme;
                    await themeController.loadFromAsset(target);
                  },
            icon: const Icon(Icons.color_lens_outlined),
            label: FxText(
              isLoadingTheme
                  ? 'Applying theme...'
                  : isSunsetTheme
                      ? 'Switch to default theme'
                      : 'Try sunset theme',
              style: FontCore.bodyStyle(),
            ),
          ),
          const SizedBox(height: 24),
          FxText(
            'Brand colors',
            size: 20,
            weight: FontWeight.w600,
            color: headingColor,
            style: FontCore.headingStyle(),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: brandColors
                .map((swatch) =>
                    _buildColorSwatch(label: swatch.label, color: swatch.color))
                .toList(),
          ),
          const SizedBox(height: 24),
          if (socialLinks.isNotEmpty) ...[
            FxText(
              'Social links',
              size: 20,
              weight: FontWeight.w600,
              color: headingColor,
              style: FontCore.headingStyle(),
            ),
            const SizedBox(height: 12),
            ...socialLinks.map(
              (entry) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: FxText(entry.label, style: FontCore.bodyStyle()),
                subtitle: FxText(entry.url, style: FontCore.bodyStyle()),
                trailing: const Icon(Icons.open_in_new),
                onTap: () {},
              ),
            ),
          ],
        ],
      ),
      /*  RefreshIndicator(
        onRefresh: widget.controller.onRefresh,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              title: const FxText('Notifications'),
              trailing: Switch(
                value: widget.controller.notificationsEnabled.value,
                onChanged: widget.controller.toggleNotifications,
              ),
            ),
            const Divider(),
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
      ), */
    );
  }

  Widget _buildColorSwatch({required String label, required Color color}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        const SizedBox(height: 8),
        FxText(label, style: FontCore.bodyStyle()),
      ],
    );
  }
}
