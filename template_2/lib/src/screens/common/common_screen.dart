import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:fx_components/fx_components.dart';
import 'package:core_app/core_app.dart' show FontCore;

class CommonScreen extends StatefulWidget {
  final CommonController controller;

  const CommonScreen({super.key, required this.controller});

  @override
  State<CommonScreen> createState() => _CommonScreenState();
}

class _CommonScreenState extends State<CommonScreen> {
  void _showInfo() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: FxText('Info • T2', style: FontCore.headingStyle()),
        content: FxText('Refreshed ${widget.controller.getRefreshCount()} times', style: FontCore.bodyStyle()),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: FxText('OK', style: FontCore.bodyStyle()))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.controller.tenantTheme;
    final backgroundColor = theme.backgroundColor;
    
    final grid = GridView.count(
      crossAxisCount: 2,
      padding: const EdgeInsets.all(16),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: widget.controller.items
          .map((e) => Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FxText.subtitle(e, style: FontCore.headingStyle()),
                      const SizedBox(height: 6),
                      FxText.caption(widget.controller.subtitle.value, style: FontCore.bodyStyle()),
                    ],
                  ),
                ),
              ))
          .toList(),
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        centerTitle: true,
        title: FxText('${widget.controller.title.value} • T2', style: FontCore.headingStyle()),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: widget.controller.onRefresh),
          IconButton(icon: const Icon(Icons.info_outline), onPressed: _showInfo),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.go('/notifications'),
          ),
        ],
      ),
      body: RefreshIndicator(onRefresh: widget.controller.onRefresh, child: grid),
      floatingActionButton: FloatingActionButton(
        heroTag: 'common_fab_t2',
        onPressed: () => ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: FxText(widget.controller.executeAction(), style: FontCore.bodyStyle()))),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}


