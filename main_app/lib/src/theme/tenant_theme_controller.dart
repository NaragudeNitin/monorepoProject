import 'package:flutter/widgets.dart';
import 'package:service_layer/service_layer.dart';

import '../config/tenant_config_loader.dart';

class TenantThemeController extends ChangeNotifier {
  TenantThemeController({
    required TenantConfig initialConfig,
    required String initialAssetPath,
    TenantConfigLoader? loader,
  })  : _config = initialConfig,
        _currentAssetPath = initialAssetPath,
        _loader = loader ?? const TenantConfigLoader();

  final TenantConfigLoader _loader;

  TenantConfig _config;
  String _currentAssetPath;
  bool _isLoading = false;

  TenantConfig get config => _config;
  String get currentAssetPath => _currentAssetPath;
  bool get isLoading => _isLoading;

  Future<void> loadFromAsset(String assetPath) async {
    if (_isLoading || assetPath == _currentAssetPath) return;
    _isLoading = true;
    notifyListeners();

    try {
      final nextConfig = await _loader.load(assetPath);
      _config = nextConfig;
      _currentAssetPath = assetPath;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

class TenantThemeControllerProvider
    extends InheritedNotifier<TenantThemeController> {
  const TenantThemeControllerProvider({
    super.key,
    required TenantThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static TenantThemeController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<TenantThemeControllerProvider>()
        ?.notifier;
  }

  static TenantThemeController of(BuildContext context) {
    final controller = maybeOf(context);
    assert(controller != null, 'TenantThemeController not found in context');
    return controller!;
  }
}

class TenantThemeAssets {
  const TenantThemeAssets._();

  static const String defaultTheme = 'assets/data/tenant_config.json';
  static const String sunsetTheme = 'assets/data/tenant_config_sunset.json';
}
