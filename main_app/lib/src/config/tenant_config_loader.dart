import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:service_layer/service_layer.dart';

class TenantConfigLoader {
  const TenantConfigLoader();

  Future<TenantConfig> load(String assetPath) async {
    try {
      final jsonString = await rootBundle.loadString(assetPath);
      final Map<String, dynamic> json =
          jsonDecode(jsonString) as Map<String, dynamic>;
      return TenantConfig.fromJson(json);
    } catch (e, stack) {
      debugPrint('TenantConfigLoader: Failed to read $assetPath - $e');
      debugPrint('$stack');
      return TenantConfig.fallback();
    }
  }
}
