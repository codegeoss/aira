import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:logger/logger.dart';

class LoggingLink extends Link {
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      lineLength: 100,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  @override
  Stream<Response> request(Request request, [NextLink? forward]) {
    final operationName = request.operation.operationName ?? 'Unnamed';
    final operationType = request.operation
        .getOperationType()
        .toString()
        .split('.')
        .last
        .toUpperCase();

    _logger
      ..i('📤 $operationType → $operationName')
      ..d('🧩 Query:\n${request.operation.document}')
      ..d('📦 Variables:\n${request.variables}');

    final responseStream = forward!(request);

    return responseStream.map((response) {
      if (response.errors != null && response.errors!.isNotEmpty) {
        _logger.e('❌ GraphQL Errors:\n${response.errors}');
      } else {
        _logger
          ..i('📥 Response for $operationName:')
          ..d(response.data);
      }
      return response;
    });
  }
}
