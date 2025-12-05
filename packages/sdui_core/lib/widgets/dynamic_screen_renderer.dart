import 'package:flutter/material.dart';
import 'package:sdui_models/sdui_models.dart';
import '../action_handler.dart';
import 'dynamic_component_builder.dart';

/// Renders a complete screen from ScreenConfig
class DynamicScreenRenderer extends StatelessWidget {
  final ScreenConfig screenConfig;
  final ActionHandler actionHandler;
  final ScrollPhysics? physics;
  final EdgeInsets? padding;

  const DynamicScreenRenderer({
    super.key,
    required this.screenConfig,
    required this.actionHandler,
    this.physics,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    if (screenConfig.components.isEmpty) {
      return const Center(child: Text('No components to display'));
    }

    return ListView.builder(
      physics: physics ?? const AlwaysScrollableScrollPhysics(),
      padding: padding ?? const EdgeInsets.all(16),
      itemCount: screenConfig.components.length,
      itemBuilder: (context, index) {
        return DynamicComponentBuilder(
          componentData: screenConfig.components[index],
          actionHandler: actionHandler,
        );
      },
    );
  }
}
