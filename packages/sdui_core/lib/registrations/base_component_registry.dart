import 'package:flutter/material.dart';
import 'package:sdui_core/sdui_core.dart';

/// Registers base/common components that are shared across all templates
/// 
/// This includes:
/// - Layout components (column, row, padding, container)
/// - Basic Flutter widgets that don't require external dependencies
/// 
/// Templates should call this first, then register their template-specific components
void registerBaseComponents() {
  // Register column layout
  WidgetRegistry.register('column', (json) {
    final props = json['props'] as Map<String, dynamic>;
    final children = (props['children'] as List?)?.cast<Map<String, dynamic>>() ?? [];
    return Column(
      mainAxisAlignment: parseMainAxisAlignment(props['mainAxisAlignment'] as String?),
      crossAxisAlignment: parseCrossAxisAlignment(props['crossAxisAlignment'] as String?),
      children: children.map((child) => WidgetRegistry.build(child)).toList(),
    );
  });

  // Register row layout
  WidgetRegistry.register('row', (json) {
    final props = json['props'] as Map<String, dynamic>;
    final children = (props['children'] as List?)?.cast<Map<String, dynamic>>() ?? [];
    return Row(
      mainAxisAlignment: parseMainAxisAlignment(props['mainAxisAlignment'] as String?),
      crossAxisAlignment: parseCrossAxisAlignment(props['crossAxisAlignment'] as String?),
      children: children.map((child) => WidgetRegistry.build(child)).toList(),
    );
  });

  // Register padding wrapper
  WidgetRegistry.register('padding', (json) {
    final props = json['props'] as Map<String, dynamic>;
    final child = props['child'] as Map<String, dynamic>?;
    return Padding(
      padding: parseEdgeInsets(props['padding'] as Map<String, dynamic>?) ?? EdgeInsets.zero,
      child: child != null ? WidgetRegistry.build(child) : null,
    );
  });

  // Register container component
  WidgetRegistry.register('fx_container', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return Container(
      padding: parseEdgeInsets(props['padding'] as Map<String, dynamic>?),
      margin: parseEdgeInsets(props['margin'] as Map<String, dynamic>?),
      decoration: BoxDecoration(
        color: parseColor(props['color'] as String?),
        borderRadius: parseBorderRadius(props['borderRadius'] as num?),
      ),
      child: props['child'] != null
          ? WidgetRegistry.build(props['child'] as Map<String, dynamic>)
          : null,
    );
  });
}

