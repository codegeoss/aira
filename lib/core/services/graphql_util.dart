import 'dart:io';

import 'package:aira/core/core.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:logger/logger.dart';

class GraphqlUtil {
  factory GraphqlUtil() => _graphqlUtil;

  GraphqlUtil._internal();

  static final GraphqlUtil _graphqlUtil = GraphqlUtil._internal();

  final _logger = Logger();

  GraphQLClient _getGraphQLClient() {
    final httpLink = HttpLink(
      AiraConfig.instance!.values.graphBaseUrl,
      defaultHeaders: {
        'Accept': 'application/json',
      },
    );

    /// With Authorization
    // final authLink = AuthLink(
    //   getToken: () async =>
    //       'Bearer ''}',
    // );
    // final link = authLink.concat(httpLink);

    final link = LoggingLink().concat(httpLink);

    return GraphQLClient(
      link: link,
      cache: GraphQLCache(store: HiveStore()),
    );
  }

  /// Executes a GraphQL query
  Future<Map<String, dynamic>> query(
    String query, {
    Map<String, dynamic>? variables,
  }) async {
    try {
      final result = await _getGraphQLClient().query(
        QueryOptions(
          document: gql(query),
          variables: variables ?? {},
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );

      if (result.hasException) {
        _logger.e(result.exception.toString());
        throw Failure(message: _parseError(result.exception!));
      }

      if (result.data == null || (result.data?.isEmpty ?? false)) {
        throw Failure(message: 'An error occurred, please try again later');
      }

      return result.data!;
    } on SocketException {
      throw Failure(message: 'No internet connection');
    } on Exception catch (err, stack) {
      _logger.e('GraphQL Query Error: $err\n$stack');
      throw Failure(message: 'An unexpected error occurred');
    }
  }

  /// Executes a GraphQL mutation
  Future<Map<String, dynamic>> mutate(
    String mutation, {
    Map<String, dynamic>? variables,
  }) async {
    try {
      final result = await _getGraphQLClient().mutate(
        MutationOptions(
          document: gql(mutation),
          variables: variables ?? {},
        ),
      );

      if (result.hasException) {
        _logger.e(result.exception.toString());
        throw Failure(message: _parseError(result.exception!));
      }

      if (result.data == null || (result.data?.isEmpty ?? false)) {
        throw Failure(message: 'An error occurred, please try again later');
      }

      return result.data!;
    } on SocketException {
      throw Failure(message: 'No internet connection');
    } on Exception catch (err, stack) {
      _logger.e('GraphQL Mutation Error: $err\n$stack');
      throw Failure(message: 'An unexpected error occurred');
    }
  }

  /// Parses GraphQL exceptions into readable messages
  String _parseError(OperationException exception) {
    if (exception.graphqlErrors.isNotEmpty) {
      return exception.graphqlErrors.first.message;
    } else if (exception.linkException != null) {
      return exception.linkException.toString();
    }
    return 'Unknown GraphQL error';
  }
}
