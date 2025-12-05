import 'package:get/get.dart';
import '../common_handlers/parent_controller.dart';
import '../common_handlers/widget_ids.dart';
import 'package:service_layer/service_layer.dart';
import '../common_handlers/base_child_controller.dart';
import '../models/view/home_model.dart';
import 'package:service_layer/service_layer.dart' show TabsRepository, WalletTab, WalletDetails;

class HomeHighlightsController extends BaseChildController<HomeController> {
  HomeHighlightsController(super.parent) {
    _templateService = TemplateService();
  }

  late final TemplateService _templateService;
  final RxString greeting = ''.obs;
  final RxList<String> highlights = <String>[].obs;
  
  
  final Rx<HomeModel?> viewModel =
      Rx<HomeModel?>(const HomeModel(greeting: '', highlights: []));

  @override
  Future<void> load() async {
    greeting.value = await _templateService.getWelcomeGreeting();
    highlights.assignAll(await _templateService.getHomeHighlights());
  }
}

class HomeWalletsController extends BaseChildController<HomeController> {
  HomeWalletsController(super.parent) {
    _tabsRepository = TabsRepository();
  }

  late final TabsRepository _tabsRepository;
  final RxList<WalletTab> tabs = <WalletTab>[].obs;

  @override
  Future<void> load() async {
    final list = await _tabsRepository.fetchTabs();
    tabs.assignAll(list);
  }
}

class HomeWalletDetailsController extends BaseChildController<HomeController> {
  HomeWalletDetailsController(super.parent) {
    _tabsRepository = TabsRepository();
  }

  late final TabsRepository _tabsRepository;
  final Rx<WalletDetails?> details = Rx<WalletDetails?>(null);

  @override
  Future<void> load() async {
    final id = parent.selectedWalletId.value;
    if (id == null) return;
    details.value = await _tabsRepository.fetchTabDetailsById(id);
  }

  Future<void> loadById(String id) async {
    details.value = await _tabsRepository.fetchTabDetailsById(id);
  }
}

class HomeController extends ParentController {
  HomeController(super.input);

  late final HomeHighlightsController highlightsController = HomeHighlightsController(this);
  late final HomeWalletsController walletsController = HomeWalletsController(this);
  late final HomeWalletDetailsController walletDetailsController = HomeWalletDetailsController(this);
  late final ActionService _actionService = ActionService();
  late final RefreshService _refreshService = RefreshService();

  final RxString greeting = ''.obs;
  final RxList<String> highlights = <String>[].obs;
  final Rx<HomeModel?> viewModel = Rx<HomeModel?>(null);
  final RxList<WalletTab> tabs = <WalletTab>[].obs;
  final RxnString selectedWalletId = RxnString();
  final Rx<WalletDetails?> selectedWalletDetails = Rx<WalletDetails?>(null);
  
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
  
  /// Execute a home action (e.g., FAB button)
  String executeAction() {
    return _actionService.executeHomeAction();
  }

  @override
  Future<void> load() async {
    await highlightsController.load();
    greeting.value = highlightsController.greeting.value;
    highlights.assignAll(highlightsController.highlights);
    update([HomeWidgetIds.greeting, HomeWidgetIds.highlights]);

    await walletsController.load();
    tabs.assignAll(walletsController.tabs);
    update([HomeWidgetIds.wallets]);

    // Initialize selection
    if (tabs.isNotEmpty) {
      selectedWalletId.value = tabs.first.id;
      await walletDetailsController.loadById(selectedWalletId.value!);
      selectedWalletDetails.value = walletDetailsController.details.value;
      update([HomeWidgetIds.walletDetails]);
    }

    viewModel.value = HomeModel(greeting: greeting.value, highlights: highlights.toList());
    markNeedsBuild();
  }

  Future<void> selectWallet(String id) async {
    if (selectedWalletId.value == id) return;
    selectedWalletId.value = id;
    await walletDetailsController.loadById(id);
    selectedWalletDetails.value = walletDetailsController.details.value;
    update([HomeWidgetIds.walletDetails]);
  }
}


