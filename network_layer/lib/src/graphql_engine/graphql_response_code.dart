import 'package:network_layer/network_layer.dart';

abstract class GraphQLEngineResponseCode {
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

  // optional custom
  int noInternet = -1;
}

class GraphQLEngineResponse {
  final String? body;
  final List<int>? bodyBytes;
  final ResponseType type;
  final Map<String, dynamic>? decodedResponse;
  final int? statusCode;

  GraphQLEngineResponse({
    this.body,
    this.bodyBytes,
    required this.type,
    this.statusCode,
    this.decodedResponse,
  });

  @override
  String toString() {
    final buffer = StringBuffer();
    buffer.writeln('---<> GraphQLResponse <>---\n');
    buffer.writeln('STATUS : $statusCode');
    buffer.writeln('TYPE   : $type');
    buffer.writeln('BODY   : $body');
    buffer.writeln('JSON   : $decodedResponse');
    return buffer.toString();
  }
}

class GraphQLEnginePayload {
  final String? node;
  Map<String, dynamic>? variables;
  final String? queryBodyFields;

  GraphQLEnginePayload.query({
    required this.node,
    required this.queryBodyFields,
    this.variables,
  });

  GraphQLEnginePayload.mutation({
    required this.node,
    this.variables,
    this.queryBodyFields,
  });
}



