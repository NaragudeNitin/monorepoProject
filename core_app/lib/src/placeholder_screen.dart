import 'package:core_app/core_app.dart';
import 'package:flutter/material.dart';
import 'package:fx_components/fx_components.dart';

class PlaceholderScreen extends StatelessWidget {
  final String targetKey;
  const PlaceholderScreen({super.key, required this.targetKey});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeHandler.currentTheme;
    final mutedTextColor = theme.bodyTextColor.withValues(alpha: 0.6);

    return Scaffold(
      backgroundColor: theme.backgroundColor,
      appBar: AppBar(
        backgroundColor: theme.backgroundColor,
        surfaceTintColor: theme.backgroundColor,
        foregroundColor: theme.headingColor,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.construction,
              size: 48,
              color: theme.primaryColor,
            ),
            const SizedBox(height: 12),
            FxText.subtitle(
              'Coming soon',
              style: FontCore.headingStyle(color: theme.headingColor),
            ),
            const SizedBox(height: 6),
            FxText.caption(
              'No screen registered for "$targetKey"',
              style: FontCore.bodyStyle(color: mutedTextColor),
              align: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
