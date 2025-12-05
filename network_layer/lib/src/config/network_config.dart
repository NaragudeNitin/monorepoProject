import 'environment.dart';

class NetworkConfig {
  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final bool useMockApi;
  final Duration mockLatency;

  const NetworkConfig({
    required this.baseUrl,
    this.connectTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 30),
    this.useMockApi = true,
    this.mockLatency = const Duration(milliseconds: 400),
  });

  factory NetworkConfig.forEnvironment(
    Environment environment, {
    bool useMockApi = false,
    Duration connectTimeout = const Duration(seconds: 15),
    Duration receiveTimeout = const Duration(seconds: 30),
    Duration mockLatency = const Duration(milliseconds: 400),
  }) {
    final String resolvedBaseUrl = _resolveBaseUrl(environment);
    return NetworkConfig(
      baseUrl: resolvedBaseUrl,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      useMockApi: useMockApi,
      mockLatency: mockLatency,
    );
  }

  static String _resolveBaseUrl(Environment environment) {
    switch (environment) {
      case Environment.dev:
        return 'https://brand1.crm-dev.fynxt.com/api/brand';
      case Environment.staging:
        // Update when staging base URL is available
        return 'https://staging.example.com';
      case Environment.prod:
        // Update when production base URL is available
        return 'https://api.example.com';
    }
  }
}
