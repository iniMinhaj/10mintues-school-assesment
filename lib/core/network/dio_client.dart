import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'interceptors/connectivity_interceptor.dart';

part 'dio_client.g.dart';

abstract final class DioClient {
  static final Dio instance = _create();

  static Dio _create() {
    final dio = Dio(
      BaseOptions(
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

/// The single Dio instance for the whole app.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) => DioClient.instance;
