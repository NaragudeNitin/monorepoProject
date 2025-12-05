import 'package:core_app/core_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:flutter/material.dart';
import 'package:template_1/src/widgets/top_navigation_bar.dart';

/// Shell widget that provides the permanent layout with top navigation bar
/// Child routes are rendered inside this shell
/// Template 1 uses top navigation instead of sidebar
@an.HomeShell()
class HomeShell extends StatefulWidget {
  final Widget child;

  const HomeShell({
    super.key,
    required this.child,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  @override
  Widget build(BuildContext context) {
    final theme = ThemeHandler.currentTheme;
    final navBarColor = theme.navBarColor;
    final backgroundColor = theme.backgroundColor;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: TopNavigationBar(
        backgroundColor: navBarColor,
        elevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: widget.child,
      ),
    );
  }
}
