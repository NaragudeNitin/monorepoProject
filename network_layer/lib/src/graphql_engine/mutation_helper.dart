import 'package:intl/intl.dart';
import 'graphql_response_code.dart';

class MutationsHelper {
  Map<String, dynamic> variableMap = {};

  String createDynamicMutation({
    required List<GraphQLEnginePayload> payloadList,
  }) {
    String variableDefString = '';
    variableMap = {};
    String queryCombinedString = '';

    for (var element in payloadList) {
      String variablizer = '';
      if (element.variables != null) {
        variableMap.addAll(element.variables!);

        final variableUsageString = element.variables!.keys
            .map((key) => '$key: \$$key')
            .join(', ');

        variablizer = '($variableUsageString)';
      }

      queryCombinedString =
          '''$queryCombinedString\n${element.node} $variablizer {
        ${element.queryBodyFields}
      }''';
    }

    variableDefString = variableMap.entries
        .map((entry) =>
            '\$${entry.key}: ${toBeginningOfSentenceCase(entry.value.runtimeType.toString() == 'Null' ? 'String' : '${entry.value.runtimeType.toString()}!')}')
        .join(', ');

    return '''
    mutation fxMutate($variableDefString) {
      $queryCombinedString
    }
  ''';
  }
}



