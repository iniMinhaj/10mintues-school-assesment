abstract final class ApiEndpoints {
  static const notices = '/notices';
  static String markAsRead({required String id}) => '/notices/$id/read';
  static const markAllAsRead = '/notices/read-all';
}
