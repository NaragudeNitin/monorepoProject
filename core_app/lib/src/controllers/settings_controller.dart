import 'package:get/get.dart';
import '../common_handlers/parent_controller.dart';
import 'package:service_layer/service_layer.dart';
import '../common_handlers/base_child_controller.dart';
import '../models/view/settings_model.dart';

class SettingsPrefsController extends BaseChildController<SettingsController> {
  SettingsPrefsController(super.parent) {
    _themeService = ThemeService();
  }

  late final ThemeService _themeService;
  final RxBool notificationsEnabled = false.obs;
  final RxString themeName = 'Light'.obs;
  final Rx<SettingsModel?> viewModel = Rx<SettingsModel?>(null);

  @override
  Future<void> load() async {
    notificationsEnabled.value = await _themeService.getNotificationsEnabled();
    themeName.value = await _themeService.getCurrentThemeName() ?? 'Light';
  }
}

class SettingsController extends ParentController {
  SettingsController(super.input);

  late final SettingsPrefsController prefsController = SettingsPrefsController(this);
  late final ThemeService _themeService = ThemeService();
  late final ActionService _actionService = ActionService();
  late final RefreshService _refreshService = RefreshService();

  final RxBool notificationsEnabled = false.obs;
  final RxString themeName = 'Light'.obs;
  final Rx<SettingsModel?> viewModel = Rx<SettingsModel?>(null);
  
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
  
  /// Toggle notifications setting
  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
    _themeService.setNotificationsEnabled(value);
    markNeedsBuild();
  }
  
  /// Update theme name
  void updateTheme(String theme) {
    themeName.value = theme;
    _themeService.setCurrentThemeName(theme);
    markNeedsBuild();
  }
  
  /// Save settings (e.g., FAB button)
  String saveSettings() {
    return _actionService.saveSettingsAction();
  }

  @override
  Future<void> load() async {
    await prefsController.load();
    notificationsEnabled.value = prefsController.notificationsEnabled.value;
    themeName.value = prefsController.themeName.value;
    viewModel.value = SettingsModel(
      notificationsEnabled: notificationsEnabled.value,
      themeName: themeName.value,
    );
    markNeedsBuild();
  }
}


