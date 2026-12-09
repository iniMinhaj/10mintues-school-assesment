import 'dart:io';

import 'package:dio/dio.dart';

import 'failures.dart';

class ErrorHandler {
  ErrorHandler._();

  static Failure handle(Object error, [StackTrace? stackTrace]) {
    if (error is DioException) return _fromDio(error, stackTrace);
    if (error is SocketException) {
      return NetworkFailure(
        debugMessage: error.message,
        stackTrace: stackTrace,
      );
    }
    if (error is FormatException) {
      return ServerFailure(debugMessage: error.message, stackTrace: stackTrace);
    }
    return UnknownFailure(
      debugMessage: error.toString(),
      stackTrace: stackTrace,
    );
  }

  static Failure _fromDio(DioException e, StackTrace? st) {
    return switch (e.type) {
      DioExceptionType.connectionError ||
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => NetworkFailure(
        debugMessage: e.message,
        stackTrace: st,
      ),
      DioExceptionType.badResponse => _fromResponse(e.response, st),
      DioExceptionType.badCertificate || DioExceptionType.unknown
          when e.error is SocketException =>
        NetworkFailure(debugMessage: e.message, stackTrace: st),
      DioExceptionType.cancel ||
      DioExceptionType.badCertificate ||
      DioExceptionType.unknown => UnknownFailure(
        debugMessage: e.message,
        stackTrace: st,
      ),
      _ => UnknownFailure(debugMessage: e.message, stackTrace: st),
    };
  }

  static Failure _fromResponse(Response<dynamic>? response, StackTrace? st) {
    final status = response?.statusCode;
    final debugMessage = _extractServerMessage(response);

    return switch (status) {
      final s? when s >= 500 => ServerFailure(
        statusCode: s,
        debugMessage: debugMessage,
        stackTrace: st,
      ),
      _ => UnknownFailure(
        statusCode: status,
        debugMessage: debugMessage,
        stackTrace: st,
      ),
    };
  }

  static String? _extractServerMessage(Response<dynamic>? response) {
    final data = response?.data;
    if (data is Map<String, dynamic>) {
      final msg = data['message'] ?? data['error'] ?? data['msg'];
      if (msg is String && msg.isNotEmpty) return msg;
    }
    return null;
  }
}
