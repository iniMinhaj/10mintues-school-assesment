import 'package:dio/dio.dart';

import '../../../../core/debug/debug_switches.dart';
import '../../../../core/network/api_endpoints.dart';
import 'mock_notice_db.dart';

class NoticesMockInterceptor extends Interceptor {
  NoticesMockInterceptor(this.db);

  final MockNoticeDb db;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await Future.delayed(const Duration(seconds: 5));

    if (options.method == 'GET' && options.path == ApiEndpoints.notices) {
      if (DebugSwitches.failNextLoad) {
        DebugSwitches.failNextLoad = false;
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
          },
        ),
      );
    }

    if (options.method == 'POST') {
      if (DebugSwitches.failNextSave) {
        DebugSwitches.failNextSave = false;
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
