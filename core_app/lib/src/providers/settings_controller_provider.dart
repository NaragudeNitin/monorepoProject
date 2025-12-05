import 'package:flutter/widgets.dart';
import 'package:core_app/src/common_handlers/generic_controller_provider.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';
import 'package:core_app/src/controllers/settings_controller.dart';

class SettingsControllerProvider extends ControllerProvider<SettingsController> {
  SettingsControllerProvider({
    super.key,
    required ParentControllerInput input,
    required Widget Function(SettingsController) builder,
  }) : super(input: input, create: (i) => SettingsController(i), builder: builder);
}


