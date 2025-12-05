import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:core_app/core_app.dart' as h;
import 'package:fx_components/fx_components.dart';
import 'package:core_app/core_app.dart' show FontCore;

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
        title: FxText('Profile Info (T1)', style: FontCore.headingStyle()),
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
        title: FxText('Profile (T1)', style: FontCore.headingStyle()),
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
            CircleAvatar(
                radius: 48,
                backgroundImage:
                    NetworkImage(widget.controller.avatarUrl.value)),
            const SizedBox(height: 16),
            FxText.h2(widget.controller.name.value,
                align: TextAlign.center, style: FontCore.headingStyle()),
            FxText(widget.controller.email.value, align: TextAlign.center, style: FontCore.bodyStyle()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'profile_fab',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: FxText(widget.controller.executeAction(), style: FontCore.bodyStyle()))),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
