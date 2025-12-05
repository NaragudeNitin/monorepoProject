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
        title: FxText('Info (T1)', style: FontCore.headingStyle()),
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
      appBar: AppBar(
        title: FxText('${widget.controller.title.value} (T1)', style: FontCore.headingStyle()),
        actions: [
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: widget.controller.onRefresh),
          IconButton(
              icon: const Icon(Icons.info_outline), onPressed: _showInfo),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.push('/notifications'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: widget.controller.onRefresh,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            FxText.subtitle(widget.controller.subtitle.value, style: FontCore.headingStyle()),
            const SizedBox(height: 12),
            ...widget.controller.items.map((e) => Card(
                  child: ListTile(
                    title: FxText(e, style: FontCore.bodyStyle()),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                )),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'common_fab_t1',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: FxText(widget.controller.executeAction(), style: FontCore.bodyStyle()))),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
