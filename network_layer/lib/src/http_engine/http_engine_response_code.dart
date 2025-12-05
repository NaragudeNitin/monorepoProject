part of 'http_engine.dart';

abstract class HttpEngineResponseCode {
  int success = 200;
  int created = 201;
  int accepted = 202;
  int nonAuthoritativeInformation = 203;
  int noContent = 204;
  int resetContent = 205;
  int partialContent = 206;

  int multipleChoices = 300;
  int movedPermanently = 301;
  int found = 302;

  int badRequest = 400;
  int unauthorized = 401;
  int paymentRequired = 402;
  int forbidden = 403;
  int notFound = 404;

  int internalServerError = 500;
  int notImplemented = 501;
  int badGateway = 502;
  int serviceUnavailable = 503;
  int gatewayTimeout = 504;
}

class HttpEngineResponse {
  final String? body;
  final List<int>? bodyBytes;
  final ResponseType type;
  final Map<String, dynamic>? decodedResponse;
  final int statusCode;

  HttpEngineResponse({
    this.body,
    this.bodyBytes,
    required this.type,
    required this.statusCode,
    this.decodedResponse,
  });

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('---<> HttpResponsePayload <>---\n');
    buffer.writeln('STATUS : $statusCode');
    buffer.writeln('TYPE   : $type');
    buffer.writeln('BODY   : $body');
    buffer.writeln('JSON   : $decodedResponse');
    return buffer.toString();
  }
}

class HttpEnginePayload {
  final String url;
  final RequestType requestType;
  final Map<String, dynamic>? queryParams;
  final Map<String, String>? headers;
  final dynamic body;
  final bool shouldRetry;
  final bool authRedirect;

  const HttpEnginePayload({
    required this.url,
    required this.requestType,
    this.queryParams,
    this.headers,
    this.body,
    this.shouldRetry = false,
    this.authRedirect = false,
  });
}



