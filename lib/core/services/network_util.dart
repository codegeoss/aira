import 'dart:async';
import 'dart:io';

import 'package:aira/core/core.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class NetworkUtil {
  factory NetworkUtil() => _networkUtil;

  NetworkUtil._internal();

  static final NetworkUtil _networkUtil = NetworkUtil._internal();

  final _logger = Logger();

  Dio _getHttpClient() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AiraConfig.instance!.values.restBaseUrl,
        contentType: 'application/json',
        headers: <String, dynamic>{'Accept': 'application/json'},
        connectTimeout: const Duration(seconds: 60 * 1000),
        receiveTimeout: const Duration(seconds: 60 * 1000),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // options.headers['Authorization'] =
          //     'Bearer ${HiveServiceImplementation().retrieveToken() ?? ''}';

          return handler.next(options);
        },
        onError: (DioException e, ErrorInterceptorHandler handler) async {
          return handler.next(e);
        },
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(requestHeader: true, requestBody: true),
      );
    }

    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () =>
        HttpClient()..badCertificateCallback = (_, _, _) => true;
    return dio;
  }

  Future<Map<String, dynamic>> multipartReq(
    String url, {
    required Map<String, dynamic> body,
    String? filePath,
    String? fileKey,
  }) async {
    try {
      final formData = FormData.fromMap(body);

      if (filePath != null) {
        final fileName = filePath.split('/').last;

        final file = await MultipartFile.fromFile(filePath, filename: fileName);

        if (fileKey == null) {
          formData.files.add(MapEntry('media_file', file));
        } else {
          formData.files.add(MapEntry(fileKey, file));
        }
      }

      final response = await _getHttpClient().post<dynamic>(
        url,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          headers: <String, dynamic>{'Accept': '*/*'},
        ),
        onSendProgress: (int send, int total) {},
      );

      final responseBody = response.data as Map<String, dynamic>;

      Logger().i(responseBody);

      if (responseBody.isEmpty) {
        throw Failure(message: 'An error occurred, please try again later');
      }

      return responseBody;
    } on SocketException catch (_) {
      throw Failure(message: 'No internet connection');
    } on TimeoutException catch (_) {
      throw Failure(message: 'Session timeout');
    } on DioException catch (err) {
      _logger
        ..d('Error: $err')
        ..i('${err.response?.statusCode}')
        ..i('Error: ${err.response?.data}');

      final data = err.response?.data as Map<String, dynamic>;

      switch (err.response!.statusCode) {
        case 400:
        case 402:
        case 403:
        case 405:
          throw Failure(
            message: data['error'].toString(),
            statusCode: err.response?.statusCode,
          );
      }

      if (DioExceptionType.unknown == err.type) {
        _logger
          ..d('Error: $err')
          ..i('${err.response?.statusCode}')
          ..i('Error: ${err.response?.data}');
        throw Exception('Server error');
      } else if (DioExceptionType.connectionTimeout == err.type) {
        throw const SocketException('No internet connection');
      } else if (DioExceptionType.connectionError == err.type) {
        throw const SocketException('No Internet Connection');
      }
      throw Exception('Server error');
    }
  }
}
