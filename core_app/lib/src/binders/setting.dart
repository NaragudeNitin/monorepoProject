import 'package:core_app/src/controllers/settings_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class SettingBase extends StatefulWidget {
  const SettingBase({super.key});

  SettingsController get controller => Get.find<SettingsController>();
}
