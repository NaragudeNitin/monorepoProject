import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:core_app/core_app.dart' as h;
import 'package:template_1/src/screens/common/iframe_screen.dart';
import 'package:fx_components/fx_components.dart';
import 'package:core_app/core_app.dart' show FontCore;

@an.Home()
class HomeScreen extends h.HomeBase {
  final HomeController controller;

  const HomeScreen({super.key, required this.controller});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _showInfo() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: FxText('Home Info (T1)', style: FontCore.headingStyle()),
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
    final theme = widget.controller.tenantTheme;
    final backgroundColor = theme.backgroundColor;
    final headingColor = theme.headingColor;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
          child: InkWell(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => IframeScreen(),
                ));
              },
              child: FxText('Home (T1)', color: headingColor, style: FontCore.headingStyle()))),

      /* RefreshIndicator(
        onRefresh: widget.controller.onRefresh,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SafeObx(() {
              return Text(widget.controller.greeting.value,
                  style: Theme.of(context).textTheme.titleLarge);
            }),
            const SizedBox(height: 12),
            SafeObx(() {
              return Column(
                children: widget.controller.highlights
                    .map((e) => Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(e),
                          ),
                        ))
                    .toList(),
              );
            }),
          ],
        ),
      ), */
      /* floatingActionButton: FloatingActionButton(
        heroTag: 'home_fab',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(widget.controller.executeAction()))),
        child: const Icon(Icons.play_arrow),
      ), */
    );
  }
}
