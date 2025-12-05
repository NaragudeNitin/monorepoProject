import 'package:network_layer/network_layer.dart';
import 'package:sdui_models/sdui_models.dart';

/// Repository for managing SDUI screen configurations
class ScreenRepository {
  final NetworkConfig _config;
  static bool _initialized = false;

  ScreenRepository({String? baseUrl, Environment environment = Environment.dev})
      : _config = baseUrl != null
            ? NetworkConfig(
                baseUrl: baseUrl,
                useMockApi: false,
              )
            : NetworkConfig.forEnvironment(
                environment,
                useMockApi: false,
              ) {
    // Initialize CodeScout and HttpEngine only once
    if (!_initialized) {
      _initializeNetwork();
      _initialized = true;
    }
  }

  void _initializeNetwork() {
    // Initialize CodeScout first (required by HttpEngine)
    // CodeScout.init() can be called multiple times safely
    CodeScout.init(
      terimalLoggingConfigutation: CodeScoutLoggingConfiguration(
        isDebugMode: true,
        devTraces: false,
        devLogs: false,
        networkCall: true,
        analyticsLogs: false,
        crashLogs: true,
        errorLogs: true,
      ),
    );

    // Initialize HttpEngine
    // HttpEngine.init() can be called multiple times - it will update the config
    HttpEngine.init(
      networkConfig: _config,
      httpEngineResponseCode: _DefaultHttpCodes(),
      retryCount: 2,
      retryDelayMs: 800,
    );
  }

  /// Fetch a screen configuration by ID
  Future<ScreenConfig> fetchScreenConfig({
    required String screenId,
    String? tenantId,
  }) async {
    final headers = <String, String>{};
    if (tenantId != null) {
      headers['X-Tenant-ID'] = tenantId;
    }

    final response = await HttpEngine.call(
      payload: HttpEnginePayload(
        url: Endpoints.screenDetail(screenId),
        requestType: RequestType.get,
        shouldRetry: true,
        headers: headers,
      ),
    );

    final map = response.decodedResponse ?? {};
    final data = map['data'] as Map<String, dynamic>?;
    if (data == null) {
      throw Exception('No data in response for screen $screenId');
    }

    return ScreenConfig.fromJson(data);
  }

  /// Save a screen configuration
  Future<void> saveScreenConfig({
    required ScreenConfig config,
    String? tenantId,
  }) async {
    final headers = <String, String>{};
    if (tenantId != null) {
      headers['X-Tenant-ID'] = tenantId;
    }

    await HttpEngine.call(
      payload: HttpEnginePayload(
        url: Endpoints.screenDetail(config.screenId),
        requestType: RequestType.put,
        shouldRetry: true,
        headers: headers,
        body: config.toJson(),
      ),
    );
  }

  /// Create a new screen configuration
  Future<ScreenConfig> createScreenConfig({
    required ScreenConfig config,
    String? tenantId,
  }) async {
    final headers = <String, String>{};
    if (tenantId != null) {
      headers['X-Tenant-ID'] = tenantId;
    }

    final response = await HttpEngine.call(
      payload: HttpEnginePayload(
        url: Endpoints.screens,
        requestType: RequestType.post,
        shouldRetry: true,
        headers: headers,
        body: config.toJson(),
      ),
    );

    final map = response.decodedResponse ?? {};
    final data = map['data'] as Map<String, dynamic>?;
    if (data == null) {
      throw Exception('No data in response for created screen');
    }

    return ScreenConfig.fromJson(data);
  }

  /// Delete a screen configuration
  Future<void> deleteScreenConfig({
    required String screenId,
    String? tenantId,
  }) async {
    final headers = <String, String>{};
    if (tenantId != null) {
      headers['X-Tenant-ID'] = tenantId;
    }

    await HttpEngine.call(
      payload: HttpEnginePayload(
        url: Endpoints.screenDetail(screenId),
        requestType: RequestType.delete,
        shouldRetry: true,
        headers: headers,
      ),
    );
  }

  /// List all screens for a tenant
  Future<List<ScreenConfig>> listTenantScreens({
    required String tenantId,
  }) async {
    final response = await HttpEngine.call(
      payload: HttpEnginePayload(
        url: Endpoints.tenantScreens(tenantId),
        requestType: RequestType.get,
        shouldRetry: true,
        headers: {'X-Tenant-ID': tenantId},
      ),
    );

    final map = response.decodedResponse ?? {};
    final List data = (map['data'] as List?) ?? const [];
    return data
        .map((e) => ScreenConfig.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(growable: false);
  }
}

class _DefaultHttpCodes extends HttpEngineResponseCode {}

