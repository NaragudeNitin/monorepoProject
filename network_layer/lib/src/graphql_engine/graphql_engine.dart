import 'package:graphql/client.dart';
import 'package:network_layer/network_layer.dart';
import 'package:network_layer/src/code_scout_network_logger/code_scout.dart';
import 'graphql_response_code.dart';
import 'mutation_helper.dart';
import 'query_helper.dart';

/// GraphQLEngine implemented using the graphql package.
class GraphQLEngine {
  GraphQLEngine._();

  static String? baseUrl;
  static Link? link;
  static late GraphQLClient _client;
  static String mutationResultField = 'message';

  static void init({String? baseURL}) {
    if (baseURL != null) {
      baseUrl = baseURL;
      link = HttpLink(baseURL);
    }

    final policies = Policies(fetch: FetchPolicy.noCache);

    _client = GraphQLClient(
      queryRequestTimeout: const Duration(seconds: 10),
      link: link!,
      cache: GraphQLCache(),
      alwaysRebroadcast: true,
      defaultPolicies: DefaultPolicies(
        watchQuery: policies,
        query: policies,
        mutate: policies,
      ),
    );
  }

  static GraphQLEngineResponse _handleResponse(
    QueryResult result,
  ) {
    if (result.hasException) {
      return GraphQLEngineResponse(
        type: ResponseType.error,
        body: 'GraphQL Error: ${result.exception.toString()}',
        statusCode: 500,
      );
    }

    final responseData = result.data;
    if (responseData != null) {
      return GraphQLEngineResponse(
        type: ResponseType.success,
        decodedResponse: result.data!,
        statusCode: 200,
      );
    }

    return GraphQLEngineResponse(
      type: ResponseType.error,
      body: 'Unknown error',
      statusCode: 500,
    );
  }

  static Future<GraphQLEngineResponse> query({
    required List<GraphQLEnginePayload> payloadList,
  }) async {
    final helper = QueryHelper();
    final options = QueryOptions(
      document: gql(helper.createDynamicQuery(payloadList: payloadList)),
      variables: helper.variableMap,
    );

    CodeScout.logNetworkCall({'type': 'gql_query', 'variables': helper.variableMap});
    final result = await _client.query(options);
    if (result.hasException) {
      CodeScout.logNetworkResponse(
        {'type': 'gql_query_result', 'error': result.exception.toString()},
        success: false,
      );
    } else {
      CodeScout.logNetworkResponse(
        {'type': 'gql_query_result', 'data': result.data},
        success: true,
      );
    }
    return _handleResponse(result);
  }

  static Future<GraphQLEngineResponse> mutate({
    required List<GraphQLEnginePayload> payloadList,
  }) async {
    final helper = MutationsHelper();
    final options = MutationOptions(
      document: gql(helper.createDynamicMutation(payloadList: payloadList)),
      variables: helper.variableMap,
    );

    CodeScout.logNetworkCall({'type': 'gql_mutation', 'variables': helper.variableMap});
    final result = await _client.mutate(options);
    if (result.hasException) {
      CodeScout.logNetworkResponse(
        {'type': 'gql_mutation_result', 'error': result.exception.toString()},
        success: false,
      );
    } else {
      CodeScout.logNetworkResponse(
        {'type': 'gql_mutation_result', 'data': result.data},
        success: true,
      );
    }
    return _handleResponse(result);
  }

  static Future<GraphQLEngineResponse> customSingleMutation({
    required String mutationString,
    required Map<String, dynamic> variables,
  }) async {
    final options = MutationOptions(
      document: gql(mutationString),
      variables: variables,
    );
    CodeScout.logNetworkCall({'type': 'gql_single_mutation', 'variables': variables});
    final result = await _client.mutate(options);
    if (result.hasException) {
      CodeScout.logNetworkResponse(
        {'type': 'gql_single_mutation_result', 'error': result.exception.toString()},
        success: false,
      );
    } else {
      CodeScout.logNetworkResponse(
        {'type': 'gql_single_mutation_result', 'data': result.data},
        success: true,
      );
    }
    return _handleResponse(result);
  }

  static void addAuthHeader(String authToken) {
    link = HttpLink(baseUrl!, defaultHeaders: {'Authorization': authToken});
    init();
  }

  static void removeAuthHeader() {
    link = HttpLink(baseUrl!);
    init();
  }
}


