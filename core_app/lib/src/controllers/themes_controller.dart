import 'package:get/get.dart';
import 'package:service_layer/service_layer.dart';
import '../common_handlers/parent_controller.dart';

class ThemesController extends ParentController {
  ThemesController(super.input);

  late final ThemesRepository _repo = ThemesRepository();
  final RxList<AppThemeModel> themes = <AppThemeModel>[].obs;
  final Rx<AppThemeModel?> selectedTheme = Rx<AppThemeModel?>(null);
  final RxString tenantId = ''.obs;

  @override
  Future<void> load() async {
    // No-op by default; call loadThemes with a tenant when ready.
  }

  Future<void> loadThemes({required String tenant}) async {
    tenantId.value = tenant;
    final list = await _repo.fetchThemes(tenantId: tenant);
    themes.assignAll(list);
    markNeedsBuild();
  }

  Future<void> loadThemeById(String id) async {
    if (tenantId.value.isEmpty) return;
    final theme = await _repo.fetchThemeById(tenantId: tenantId.value, id: id);
    selectedTheme.value = theme;
    markNeedsBuild();
  }
}


