import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'api_endpoints.dart';
import 'interceptors/connectivity_interceptor.dart';

/// Holds the single Dio instance used by the whole app.
///
/// Feature interceptors (e.g. the notices mock API) are added to
/// [instance] at startup in main.dart.
abstract final class DioClient {
  static final Dio instance = _create();

  static Dio _create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        // The mock API answers after 5s, so this must stay above that.
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 10),
        responseType: ResponseType.json,
        headers: const {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    // Runs first, so an offline device fails fast even with the mock API.
    dio.interceptors.add(ConnectivityInterceptor());

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(requestBody: true, responseBody: true),
      );
    }

    return dio;
  }
}
