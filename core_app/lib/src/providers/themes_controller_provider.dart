import 'package:get/get.dart';
import '../controllers/themes_controller.dart';
import '../common_handlers/parent_controller.dart';

class ThemesControllerProvider {
  static ThemesController put(ParentControllerInput input) {
    return Get.put(ThemesController(input), permanent: true);
  }

  static ThemesController find() {
    return Get.find<ThemesController>();
  }
}


