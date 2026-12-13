import 'package:dio/dio.dart';

import '../../../../core/debug/debug_switches.dart';
import '../../../../core/network/api_endpoints.dart';
import 'mock_notice_db.dart';

class NoticesMockInterceptor extends Interceptor {
  NoticesMockInterceptor(this.db);

  final MockNoticeDb db;

  static const _firstLoadDelay = Duration(seconds: 5);
  static const _delay = Duration(milliseconds: 500);
  bool _firstLoadDone = false;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isFirstLoad = options.method == 'GET' && !_firstLoadDone;
    await Future.delayed(isFirstLoad ? _firstLoadDelay : _delay);
    if (isFirstLoad) _firstLoadDone = true;

    if (options.method == 'GET' && options.path == ApiEndpoints.notices) {
      if (DebugSwitches.failNextLoad.value) {
        DebugSwitches.failNextLoad.value = false;
        return handler.reject(_serverError(options));
      }

      final unreadOnly = options.queryParameters['filter'] == 'unread';

      return handler.resolve(
        Response(
          requestOptions: options,
          statusCode: 200,
          data: {
            'server_time': DateTime.now().toIso8601String(),
            'notices': db.getNotices(unreadOnly: unreadOnly),
            // Empty state: comment out the line above and use this one.
            // 'notices': <Map<String, dynamic>>[],
          },
        ),
      );
    }

    if (options.method == 'POST') {
      if (DebugSwitches.failNextSave.value) {
        DebugSwitches.failNextSave.value = false;
        return handler.reject(_serverError(options));
      }

      if (options.path == ApiEndpoints.markAllAsRead) {
        final count = db.markAllRead();
        return handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'updated': count},
          ),
        );
      }

      if (options.path.endsWith('/read')) {
        final id = options.path.split('/')[2];
        db.markRead(id);
        return handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'id': id, 'is_read': true},
          ),
        );
      }
    }

    handler.next(options);
  }

  DioException _serverError(RequestOptions options) {
    return DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response(requestOptions: options, statusCode: 500),
    );
  }
}
