import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'api_exception.dart';
import 'mock_api_interceptor.dart';

class NetworkApiServices {
  NetworkApiServices({Dio? dio}) : _dio = dio ?? _sharedDio;

  // One Dio for the whole app, so the mock server keeps its read flags.
  // Real server later: remove the interceptor and set AppUrl.baseUrl.
  static final Dio _sharedDio = Dio()..interceptors.add(MockApiInterceptor());

  final Dio _dio;

  Future<dynamic> getApi(
    String url, {
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.get<dynamic>(
        url,
        queryParameters: queryParams,
      );
      debugPrint('GET $url -> ${response.statusCode}');
      return response.data;
    } on DioException catch (e) {
      debugPrint('GET ERROR: $e');
      throw _toApiException(e);
    }
  }

  Future<dynamic> postApi(String url, [dynamic data]) async {
    try {
      final response = await _dio.post<dynamic>(url, data: data);
      debugPrint('POST $url -> ${response.statusCode}');
      return response.data;
    } on DioException catch (e) {
      debugPrint('POST ERROR: $e');
      throw _toApiException(e);
    }
  }

  // Dio throws for every non-2xx status, so all errors end up here.
  ApiException _toApiException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
        return ApiException(ApiException.noInternetMessage);
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException('Request timed out. Please try again.');
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        final body = e.response?.data;
        final message = body is Map && body['message'] != null
            ? body['message'].toString()
            : 'Something went wrong ($code)';
        return ApiException(message, statusCode: code);
      default:
        return ApiException('Unexpected error occurred.');
    }
  }
}
