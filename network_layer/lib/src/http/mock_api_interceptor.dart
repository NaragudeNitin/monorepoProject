import 'dart:async';
import 'package:dio/dio.dart';
import '../config/endpoints.dart';
import '../mock/mock_data.dart' as mock;

class MockApiInterceptor extends Interceptor {
  final Duration latency;
  MockApiInterceptor({this.latency = const Duration(milliseconds: 400)});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final path = options.path;

    if (options.method.toUpperCase() == 'GET' &&
        (path == Endpoints.tabs || path == Endpoints.tabDetails || path.startsWith('/tabs/details/'))) {
      await Future.delayed(latency);

      if (path == Endpoints.tabs) {
        final response = Response(
          requestOptions: options,
          data: mock.tabListData,
          statusCode: 200,
        );
        handler.resolve(response);
        return;
      }

      if (path == Endpoints.tabDetails) {
        final response = Response(
          requestOptions: options,
          data: mock.tabDetailsData,
          statusCode: 200,
        );
        handler.resolve(response);
        return;
      }

      // handle /tabs/details/:id
      if (path.startsWith('/tabs/details/')) {
        final id = path.split('/').last;
        final list = (mock.tabDetailsData['data'] as List).cast<Map<String, Object?>>();
        final match = list.firstWhere(
          (e) => e['id'] == id,
          orElse: () => {},
        );
        if (match.isEmpty) {
          handler.resolve(Response(
            requestOptions: options,
            statusCode: 404,
            data: {'status': 'not_found', 'message': 'Tab $id not found'},
          ));
          return;
        }
        handler.resolve(Response(
          requestOptions: options,
          statusCode: 200,
          data: {'status': 'success', 'data': match},
        ));
        return;
      }
    }

    handler.next(options);
  }
}


