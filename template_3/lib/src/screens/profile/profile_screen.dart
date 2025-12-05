import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:core_app/core_app.dart' as h;
import 'package:fx_components/fx_components.dart';

@an.Profile()
class ProfileScreen extends h.ProfileBase {
  final ProfileController controller;

  const ProfileScreen({super.key, required this.controller});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _showInfo() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const FxText('Profile Info'),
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
        title: const FxText('Profile'),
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
            Row(
              children: [
                CircleAvatar(
                    radius: 36,
                    backgroundImage:
                        NetworkImage(widget.controller.avatarUrl.value)),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FxText(widget.controller.name.value,
                        style: Theme.of(context).textTheme.titleLarge),
                    FxText.body(widget.controller.email.value),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'profile_fab',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: FxText(widget.controller.executeAction()))),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
