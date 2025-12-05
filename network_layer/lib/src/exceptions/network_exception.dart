import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException(this.message, {this.statusCode});

  @override
  String toString() => 'NetworkException($statusCode): $message';

  static NetworkException fromDio(DioException e) {
    final code = e.response?.statusCode;
    final msg = e.response?.data is Map && (e.response?.data['message'] is String)
        ? e.response?.data['message'] as String
        : (e.message ?? 'Unknown network error');
    return NetworkException(msg, statusCode: code);
  }
}
