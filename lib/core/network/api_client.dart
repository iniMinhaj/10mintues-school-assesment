import 'package:dio/dio.dart';

import 'dio_client.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({Dio? dio}) : _dio = dio ?? DioClient.instance;

  // ── GET ──────────────────────────────────────────────────────

  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
    Options? options,
  }) {
    return _dio.get(endpoint, queryParameters: queryParams, options: options);
  }

  // ── POST ─────────────────────────────────────────────────────

  Future<Response> post(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParams,
    Options? options,
  }) {
    return _dio.post(
      endpoint,
      data: data,
      queryParameters: queryParams,
      options: options,
    );
  }
}
