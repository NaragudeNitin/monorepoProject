import 'package:flutter/widgets.dart';
import 'package:core_app/src/common_handlers/generic_controller_provider.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';
import 'package:core_app/src/controllers/common_controller.dart';

class CommonControllerProvider extends ControllerProvider<CommonController> {
  CommonControllerProvider({
    super.key,
    required ParentControllerInput input,
    required Widget Function(CommonController) builder,
  }) : super(input: input, create: (i) => CommonController(i), builder: builder);
}


