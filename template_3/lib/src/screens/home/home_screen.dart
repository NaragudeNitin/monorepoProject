import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:core_app/core_app.dart' as h;
import 'package:fx_components/fx_components.dart';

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
        title: const FxText('Home Info'),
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
    final theme = widget.controller.tenantTheme;
    final backgroundColor = theme.backgroundColor;
    
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const FxText('Home'),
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
          padding: const EdgeInsets.all(16),
          children: [
            SafeObx(() {
              return FxText.h2(widget.controller.greeting.value);
            }),
            const SizedBox(height: 12),
            SafeObx(() {
              return Column(
                children: widget.controller.highlights
                    .map((e) => ListTile(
                          leading: const Icon(Icons.check_circle_outline),
                          title: FxText(e),
                        ))
                    .toList(),
              );
            }),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'home_fab',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: FxText(widget.controller.executeAction()))),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
