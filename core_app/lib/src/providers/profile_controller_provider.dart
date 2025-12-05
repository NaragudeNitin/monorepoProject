import 'package:flutter/widgets.dart';
import 'package:core_app/src/common_handlers/generic_controller_provider.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';
import 'package:core_app/src/controllers/profile_controller.dart';

class ProfileControllerProvider extends ControllerProvider<ProfileController> {
  ProfileControllerProvider({
    super.key,
    required ParentControllerInput input,
    required Widget Function(ProfileController) builder,
  }) : super(input: input, create: (i) => ProfileController(i), builder: builder);
}


