class AppUrl {
  AppUrl._();

  // Not a real server: MockApiInterceptor answers every request.
  static const String baseUrl = 'https://mock.notice101.local';

  static const String notices = '$baseUrl/notices';
  static const String markAllRead = '$baseUrl/notices/read-all';
  static String markRead(String id) => '$baseUrl/notices/$id/read';
  static String markUnread(String id) => '$baseUrl/notices/$id/unread';
}
