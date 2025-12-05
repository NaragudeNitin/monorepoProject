import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:network_layer/network_layer.dart';
import 'package:network_layer/src/code_scout_network_logger/code_scout.dart';

part 'http_engine_response_code.dart';

typedef AuthValidator = Function(HttpEngineResponse);
typedef DownloadProgressCallback = void Function(int received, int total);
typedef OnBeforeRequest = FutureOr<void> Function(HttpEnginePayload payload);
typedef OnAfterResponse = FutureOr<void> Function(HttpEngineResponse response);
typedef OnError = void Function(HttpEngineResponse response);
typedef CustomErrorMessageHandler = String Function(HttpEngineResponse response);

/// HttpEngine implemented on top of Dio, inspired by cp_network_services.
class HttpEngine {
  HttpEngine._();

  static late Dio _dio;
  static bool _isInitialized = false;

  static int _retryCount = 3;
  static int _retryDelayMs = 2000;
  static AuthValidator? _authValidator;
  static OnBeforeRequest? _onBeforeRequest;
  static OnAfterResponse? _onAfterResponse;
  static OnError? _onError;
  static CustomErrorMessageHandler? _customErrorMessageHandler;
  static late HttpEngineResponseCode _httpEngineResponseCode;

  /// Initialize the engine with a NetworkConfig for base options and interceptors.
  static void init({
    required NetworkConfig networkConfig,
    required HttpEngineResponseCode httpEngineResponseCode,
    int retryCount = 3,
    int retryDelayMs = 2000,
    AuthValidator? authValidator,
    OnBeforeRequest? onBeforeRequest,
    OnAfterResponse? onAfterResponse,
    OnError? onError,
    CustomErrorMessageHandler? customErrorMessageHandler,
  }) {
    _retryCount = retryCount;
    _retryDelayMs = retryDelayMs;
    _authValidator = authValidator;
    _onBeforeRequest = onBeforeRequest;
    _onAfterResponse = onAfterResponse;
    _onError = onError;
    _customErrorMessageHandler = customErrorMessageHandler;
    _httpEngineResponseCode = httpEngineResponseCode;

    _dio = HttpClient(networkConfig).dio;
    _isInitialized = true;
  }

  static void reconnect({
    required NetworkConfig networkConfig,
  }) {
    init(
      networkConfig: networkConfig,
      httpEngineResponseCode: _httpEngineResponseCode,
      retryCount: _retryCount,
      retryDelayMs: _retryDelayMs,
      authValidator: _authValidator,
      onBeforeRequest: _onBeforeRequest,
      onAfterResponse: _onAfterResponse,
      onError: _onError,
      customErrorMessageHandler: _customErrorMessageHandler,
    );
  }

  static void addHeaders(Map<String, String> headers) {
    _dio.options.headers.addAll(headers);
  }

  static void setHeaders(Map<String, String> headers) {
    _dio.options.headers = headers;
  }

  static void removeHeaders(Iterable<String> headerKeys) {
    for (final key in headerKeys) {
      _dio.options.headers.remove(key);
    }
  }

  static HttpEngineResponse _applyCustomErrorMessage(
    HttpEngineResponse response,
  ) {
    if (_customErrorMessageHandler != null &&
        response.type != ResponseType.success) {
      final customMessage = _customErrorMessageHandler!(response);
      return HttpEngineResponse(
        body: customMessage,
        type: response.type,
        bodyBytes: response.bodyBytes,
        decodedResponse: response.decodedResponse,
        statusCode: response.statusCode,
      );
    }
    return response;
  }

  static HttpEngineResponse _handleResponse(
    Response response,
    HttpEnginePayload payload,
  ) {
    final statusCode = response.statusCode ?? 0;
    final data = response.data;

    Map<String, dynamic>? responseData;
    String? bodyString;
    List<int>? bodyBytes;

    try {
      if (data is Map<String, dynamic>) {
        responseData = data;
      } else if (data is String) {
        bodyString = data;
        responseData = jsonDecode(data) as Map<String, dynamic>?;
      } else if (data is List<int>) {
        bodyBytes = data;
      }
    } catch (_) {
      // ignore json decode errors; we'll fall back to raw body
    }

    if (statusCode == _httpEngineResponseCode.success) {
      return HttpEngineResponse(
        body: bodyString,
        type: ResponseType.success,
        bodyBytes: bodyBytes,
        decodedResponse: responseData,
        statusCode: statusCode,
      );
    }

    if (statusCode == _httpEngineResponseCode.unauthorized &&
        _authValidator != null &&
        payload.authRedirect) {
      final resp = HttpEngineResponse(
        body: bodyString,
        type: ResponseType.authError,
        bodyBytes: bodyBytes,
        decodedResponse: responseData,
        statusCode: statusCode,
      );
      _authValidator!(resp);
      return resp;
    }

    final errorResponse = HttpEngineResponse(
      body: bodyString,
      type: statusCode == _httpEngineResponseCode.unauthorized
          ? ResponseType.authError
          : ResponseType.error,
      bodyBytes: bodyBytes,
      decodedResponse: responseData,
      statusCode: statusCode,
    );

    _onError?.call(errorResponse);
    return _applyCustomErrorMessage(errorResponse);
  }

  static Future<HttpEngineResponse> call({
    required HttpEnginePayload payload,
  }) async {
    if (!_isInitialized) {
      throw StateError('HttpEngine not initialized. Call HttpEngine.init first.');
    }

    // Call onBeforeRequest callback if provided
    if (_onBeforeRequest != null) {
      await _onBeforeRequest!(payload);
    }
    // Log outbound call
    CodeScout.logNetworkCall(payload);

    int attempt = 0;
    Response? response;
    while (true) {
      try {
        switch (payload.requestType) {
          case RequestType.get:
            response = await _dio.get(
              payload.url,
              queryParameters: payload.queryParams,
              options: Options(headers: payload.headers),
            );
            break;
          case RequestType.post:
            response = await _dio.post(
              payload.url,
              data: payload.body,
              options: Options(headers: payload.headers),
            );
            break;
          case RequestType.put:
            response = await _dio.put(
              payload.url,
              data: payload.body,
              options: Options(headers: payload.headers),
            );
            break;
          case RequestType.patch:
            response = await _dio.patch(
              payload.url,
              data: payload.body,
              options: Options(headers: payload.headers),
            );
            break;
          case RequestType.delete:
            response = await _dio.delete(
              payload.url,
              options: Options(headers: payload.headers),
            );
            break;
        }

        final engineResponse = _handleResponse(response, payload);
        CodeScout.logNetworkResponse(
          engineResponse,
          success: engineResponse.type == ResponseType.success,
        );

        // Call onAfterResponse callback if provided
        if (_onAfterResponse != null) {
          await _onAfterResponse!(engineResponse);
        }

        return engineResponse;
      } on DioException catch (e, stack) {
        attempt += 1;

        // If no retry or exceeded attempts, break
        if (!payload.shouldRetry || attempt > _retryCount) {
          final statusCode = e.response?.statusCode ?? 500;
          final data = e.response?.data;
          String? bodyString;
          Map<String, dynamic>? decoded;
          try {
            bodyString = data is String ? data : null;
            if (data is Map<String, dynamic>) {
              decoded = data;
            } else if (bodyString != null) {
              decoded = jsonDecode(bodyString) as Map<String, dynamic>?;
            }
          } catch (_) {}

          final errorResponse = HttpEngineResponse(
            type: statusCode == _httpEngineResponseCode.unauthorized
                ? ResponseType.authError
                : ResponseType.error,
            statusCode: statusCode,
            body: bodyString ?? e.message,
            decodedResponse: decoded,
          );

          _onError?.call(errorResponse);
          CodeScout.logNetworkResponse(
            errorResponse,
            error: e,
            stackTrace: stack,
            success: false,
          );
          return _applyCustomErrorMessage(errorResponse);
        }

        // Wait and retry
        await Future.delayed(Duration(milliseconds: _retryDelayMs));
      }
    }
  }
}

enum RequestType { get, post, put, patch, delete }

enum ResponseType { success, error, authError, serverError }


