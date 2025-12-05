import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/theme/theme_handler.dart';
import 'package:fx_components/fx_components.dart';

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
        title: const FxText('Common Info • T3'),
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
    // Different UI from T1/T2: masonry-like cards with gradient headers
    final theme = ThemeHandler.currentTheme;
    final primaryColors = [
      theme.primaryColor,
      theme.secondaryColor,
      theme.tertiaryColor,
      theme.primaryColor.withValues(alpha: 0.7),
      theme.secondaryColor.withValues(alpha: 0.7),
      theme.tertiaryColor.withValues(alpha: 0.7),
    ];
    final tiles = widget.controller.items.asMap().entries.map((entry) {
      final index = entry.key;
      final text = entry.value;
      final color = primaryColors[index % primaryColors.length];
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.15),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withValues(alpha: 0.85),
                      color.withValues(alpha: 0.55)
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.dashboard_customize,
                      color: theme.buttonTextColor,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FxText(
                        widget.controller.subtitle.value,
                        color: theme.buttonTextColor,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: FxText.subtitle(text),
              ),
            ],
          ),
        ),
      );
    }).toList();

    return Scaffold(
      backgroundColor: widget.controller.tenantTheme.backgroundColor,
      appBar: AppBar(
        title: FxText('${widget.controller.title.value} • T3'),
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
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 720;
            final crossAxisCount = isWide ? 3 : 2;
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: tiles.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: isWide ? 1.3 : 1.1,
              ),
              itemBuilder: (_, i) => tiles[i],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'common_fab_t3',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: FxText(widget.controller.executeAction()))),
        icon: const Icon(Icons.play_arrow),
        label: const FxText('Run'),
      ),
    );
  }
}
