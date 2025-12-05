import 'package:network_layer/network_layer.dart';
import '../models/theme/app_theme_model.dart';

class ThemesRepository {
  final NetworkConfig _config;

  ThemesRepository({String? baseUrl, Environment environment = Environment.dev})
      : _config = baseUrl != null
            ? NetworkConfig(
                baseUrl: baseUrl,
                useMockApi: false,
              )
            : NetworkConfig.forEnvironment(
                environment,
                useMockApi: false,
              ) {
    HttpEngine.init(
      networkConfig: _config,
      httpEngineResponseCode: _DefaultHttpCodes(),
      retryCount: 2,
      retryDelayMs: 800,
    );
  }

  Future<List<AppThemeModel>> fetchThemes({required String tenantId}) async {
    final response = await HttpEngine.call(
      payload: HttpEnginePayload(
        url: Endpoints.themes,
        requestType: RequestType.get,
        shouldRetry: true,
        headers: {'X-Tenant-ID': tenantId},
      ),
    );
    final map = response.decodedResponse ?? {};
    final List data = (map['data'] as List?) ?? const [];
    return data
        .map((e) => AppThemeModel.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList(growable: false);
  }

  Future<AppThemeModel?> fetchThemeById({
    required String tenantId,
    required String id,
  }) async {
    final response = await HttpEngine.call(
      payload: HttpEnginePayload(
        url: Endpoints.themeById(id),
        requestType: RequestType.get,
        shouldRetry: true,
        headers: {'X-Tenant-ID': tenantId},
      ),
    );
    final map = response.decodedResponse ?? {};
    final data = map['data'];
    if (data == null) return null;
    return AppThemeModel.fromMap(Map<String, dynamic>.from(data as Map));
  }
}

class _DefaultHttpCodes extends HttpEngineResponseCode {}

