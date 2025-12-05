import 'package:get/get.dart';
import '../common_handlers/parent_controller.dart';
import 'package:service_layer/service_layer.dart';
import '../common_handlers/base_child_controller.dart';
import '../models/view/common_model.dart';

class CommonItemsController extends BaseChildController<CommonController> {
  CommonItemsController(super.parent) {
    _tabsRepository = TabsRepository();
  }

  late final TabsRepository _tabsRepository;
  final RxList<String> items = <String>[].obs;

  @override
  Future<void> load() async {
    final tabs = await _tabsRepository.fetchTabs();
    items.assignAll(tabs.map((t) => t.name));
  }
}

class CommonController extends ParentController {
  CommonController(super.input);

  late final CommonItemsController itemsController = CommonItemsController(this);
  late final ActionService _actionService = ActionService();
  late final RefreshService _refreshService = RefreshService();

  final RxString title = 'Common Screen'.obs;
  final RxString subtitle = 'Shared data across templates'.obs;
  final RxList<String> items = <String>[].obs;
  final Rx<CommonModel?> viewModel = Rx<CommonModel?>(null);
  
  // Refresh functionality
  final RxInt refreshCount = 0.obs;
  
  /// Refresh the screen data
  Future<void> onRefresh() async {
    await _refreshService.refresh<void>(
      load: () async => await load(),
      after: (_) {
        refreshCount.value++;
        markNeedsBuild();
      },
    );
  }
  
  /// Get the current refresh count for display
  int getRefreshCount() => refreshCount.value;
  
  /// Execute a common action (e.g., FAB button)
  String executeAction() {
    return _actionService.executeCommonAction();
  }

  @override
  Future<void> load() async {
    try {
      await itemsController.load();
      items.assignAll(itemsController.items);
      title.value = 'Common Screen';
      subtitle.value = 'Shared data across templates';
      viewModel.value = CommonModel(title: title.value, subtitle: subtitle.value, items: items.toList());
    } catch (_) {
      items.assignAll(['Alpha', 'Beta', 'Gamma', 'Delta']);
      viewModel.value = CommonModel(title: title.value, subtitle: subtitle.value, items: items.toList());
    }
    markNeedsBuild();
  }
}


