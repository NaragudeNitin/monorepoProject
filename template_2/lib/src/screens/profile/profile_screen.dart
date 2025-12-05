import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/controllers/providers.dart';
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
        title: FxText('Profile Info • T2', style: FontCore.headingStyle()),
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
    
    final body = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(widget.controller.avatarUrl.value)),
          const SizedBox(height: 12),
          FxText(widget.controller.name.value, style: FontCore.bodyStyle()),
          FxText.caption(widget.controller.email.value, style: FontCore.bodyStyle()),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        centerTitle: true,
        title: FxText('Profile • T2', style: FontCore.headingStyle()),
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
          child: ListView(children: [SizedBox(height: 320, child: body)])),
      floatingActionButton: FloatingActionButton(
        heroTag: 'profile_fab',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: FxText(widget.controller.executeAction(), style: FontCore.bodyStyle()))),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
