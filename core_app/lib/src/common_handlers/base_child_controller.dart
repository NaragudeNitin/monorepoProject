import 'package:get/get.dart';
import 'parent_controller.dart';

abstract class BaseChildController<TParent extends ParentController> extends GetxController {
  final TParent parent;
  BaseChildController(this.parent);

  Future<void> load();
}



