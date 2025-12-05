import 'package:dio/dio.dart';
import '../config/network_config.dart';
import 'mock_api_interceptor.dart';
import 'logging_interceptor.dart';
import 'error_interceptor.dart';

class HttpClient {
  final Dio dio;

  HttpClient(NetworkConfig config)
      : dio = Dio(BaseOptions(
          baseUrl: config.baseUrl,
          connectTimeout: config.connectTimeout,
          receiveTimeout: config.receiveTimeout,
        )) {
    // Add MockApiInterceptor first so it can intercept requests before network calls
    if (config.useMockApi) {
      dio.interceptors.insert(0, MockApiInterceptor(latency: config.mockLatency));
    }
    
    // Add common interceptors
    dio.interceptors.add(LoggingInterceptor());
    dio.interceptors.add(ErrorInterceptor());
  }
}
