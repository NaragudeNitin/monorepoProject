import 'package:core_app/src/controllers/profile_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class ProfileBase extends StatefulWidget {
  const ProfileBase({super.key});

  ProfileController get controller => Get.find<ProfileController>();
}
