import 'package:get/get.dart';
import 'package:service_layer/service_layer.dart' show TenantConfig;

import '../theme/tenant_theme_data.dart';

class ParentControllerInput {
  final String templateName;
  final String? userId;
  final String? tenantId;
  final TenantConfig? tenantConfig;
  final String? themeName;

  const ParentControllerInput({
    required this.templateName,
    this.userId,
    this.tenantId,
    this.tenantConfig,
    this.themeName,
  });
}

abstract class ParentController extends GetxController {
  final ParentControllerInput input;
  ParentController(this.input) {
    _tenantConfig = input.tenantConfig ?? TenantConfig.fallback();
    tenantTheme = TenantThemeData.fromConfig(_tenantConfig);
  }

  // Triggers UI rebuilds via providers without requiring Obx in templates
  final RxInt uiVersion = 0.obs;
  late final TenantConfig _tenantConfig;
  late final TenantThemeData tenantTheme;

  TenantConfig get tenantConfig => _tenantConfig;

  void markNeedsBuild() {
    uiVersion.value++;
  }

  Future<void> load();
}
