import 'package:core_app/src/controllers/home_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class HomeBase extends StatefulWidget {
  const HomeBase({super.key});

  HomeController get controller => Get.find<HomeController>();
}
