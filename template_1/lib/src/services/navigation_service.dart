import 'dart:async';

import 'package:flutter/material.dart';

/// Simple DTO describing a navigation entry for the top navigation bar.
class NavigationItem {
  final String route;
  final String label;
  final IconData icon;

  const NavigationItem({
    required this.route,
    required this.label,
    required this.icon,
  });

  factory NavigationItem.fromJson(Map<String, dynamic> json) {
    return NavigationItem(
      route: (json['route'] as String?) ?? '/home',
      label: (json['label'] as String?) ?? 'Untitled',
      icon: _iconFromString(json['icon'] as String?),
    );
  }
}

/// Fake backend client that mimics loading navigation entries from an API.
class NavigationService {
  const NavigationService();

  Future<List<NavigationItem>> fetchNavItems() async {
    // Simulate latency to mimic a real network call.
    await Future<void>.delayed(const Duration(milliseconds: 450));

    // Mock API payload; replace with actual REST/GraphQL call.
    const payload = [
      {'route': '/home', 'label': 'Overview', 'icon': 'dashboard'},
      {'route': '/wallets', 'label': 'Wallets', 'icon': 'wallet'},
      {'route': '/partners', 'label': 'Partners', 'icon': 'groups'},
      {'route': '/settings', 'label': 'Settings', 'icon': 'tune'},
      {'route': '/notifications', 'label': 'Alerts', 'icon': 'notifications'},
    ];

    return payload.map(NavigationItem.fromJson).toList();
  }
}

IconData _iconFromString(String? value) {
  switch (value) {
    case 'dashboard':
      return Icons.dashboard;
    case 'wallet':
      return Icons.wallet;
    case 'groups':
      return Icons.groups;
    case 'notifications':
      return Icons.notifications_active;
    case 'tune':
      return Icons.tune;
    default:
      return Icons.circle;
  }
}
