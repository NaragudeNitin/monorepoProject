import 'package:flutter/material.dart';

class SidebarItemModel {
  final String id;
  final String title;
  final String? iconName; // optional, default icon used if null/empty
  final int? iconCodePoint; // optional, allows direct IconData from JSON
  final String? iconFontFamily; // e.g., 'MaterialIcons'
  final String? iconPackage; // optional package name if any
  final bool? matchTextDirection; // optional
  final String? targetKey; // canonical routing key; defaults to id if null
  final bool enabled;
  final IconData? iconData;
  SidebarItemModel({
    required this.id,
    required this.title,
    this.iconName,
    this.iconCodePoint,
    this.iconFontFamily,
    this.iconPackage,
    this.matchTextDirection,
    this.targetKey,
    this.enabled = true,
    this.iconData,
  });

  factory SidebarItemModel.fromJson(Map<String, dynamic> json) {
    return SidebarItemModel(
      id: json['id'] as String,
      title: json['title'] as String,
      iconName: json['iconName'] as String?,
      iconCodePoint: json['iconCodePoint'] as int?,
      iconFontFamily: json['iconFontFamily'] as String?,
      iconPackage: json['iconPackage'] as String?,
      matchTextDirection: json['matchTextDirection'] as bool?,
      targetKey: json['targetKey'] as String?,
      enabled: json['enabled'] as bool? ?? true,
      iconData: json['iconData'] as IconData?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'iconName': iconName,
      'iconCodePoint': iconCodePoint,
      'iconFontFamily': iconFontFamily,
      'iconPackage': iconPackage,
      'matchTextDirection': matchTextDirection,
      'targetKey': targetKey,
      'enabled': enabled,
      'iconData': iconData,
    };
  }
}
