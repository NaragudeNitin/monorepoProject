import 'package:flutter/widgets.dart';
import 'package:core_app/src/common_handlers/generic_controller_provider.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';
import 'package:core_app/src/controllers/home_controller.dart';

class HomeControllerProvider extends ControllerProvider<HomeController> {
  HomeControllerProvider({
    super.key,
    required ParentControllerInput input,
    required Widget Function(HomeController) builder,
  }) : super(input: input, create: (i) => HomeController(i), builder: builder);
}


