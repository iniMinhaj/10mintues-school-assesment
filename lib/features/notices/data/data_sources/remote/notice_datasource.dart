import 'package:notice_board/core/network/api_client.dart';
import 'package:notice_board/core/network/api_endpoints.dart';

import '../../model/notice_model.dart';

abstract class NoticeDataSource {
  Future<List<NoticeModel>> getNotices();
  Future<void> markAsRead({required String noticeId});
  Future<int> markAllAsRead();
}

class NoticeDataSourceImpl implements NoticeDataSource {
  final ApiClient apiClient;

  NoticeDataSourceImpl({required this.apiClient});

  @override
  Future<List<NoticeModel>> getNotices() async {
    final response = await apiClient.get(ApiEndpoints.notices);
    final data = response.data['notices'] as List<dynamic>;
    return data.map((json) => NoticeModel.fromJson(json)).toList();
  }

  @override
  Future<void> markAsRead({required String noticeId}) async {
    await apiClient.post(ApiEndpoints.markAsRead(id: noticeId));
  }

  @override
  Future<int> markAllAsRead() async {
    final response = await apiClient.post(ApiEndpoints.markAllAsRead);
    return response.data['updated'] as int;
  }
}
