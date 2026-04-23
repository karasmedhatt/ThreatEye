/// API endpoint paths.
/// Append these to [ApiConstants.baseUrl] when building requests.
class Endpoints {
  Endpoints._();

  // Auth
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';

  // Dashboard
  static const String dashboardStats = '/dashboard/stats';
  static const String systemStatus = '/dashboard/status';

  // Alerts
  static const String alerts = '/alerts';
  static String alertById(String id) => '/alerts/$id';
  static const String resolveAlert = '/alerts/resolve';
  static const String blockIp = '/alerts/block-ip';

  // Notifications
  static const String notifications = '/notifications';
  static const String markNotificationRead = '/notifications/read';

  // Reports
  static const String reports = '/reports';
  static const String reportSummary = '/reports/summary';

  // Chatbot
  static const String chatbotMessage = '/chatbot/message';
}