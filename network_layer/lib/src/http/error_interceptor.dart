import 'package:dio/dio.dart';
import '../exceptions/network_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: NetworkException.fromDio(err),
        response: err.response,
        type: err.type,
        stackTrace: err.stackTrace,
      ),
    );
  }
}