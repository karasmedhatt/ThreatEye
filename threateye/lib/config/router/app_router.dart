import 'package:flutter/material.dart';
import 'package:threateye/features/alerts/presentation/pages/alert_detail_page.dart';
import 'package:threateye/features/alerts/presentation/pages/alerts_page.dart';
import 'package:threateye/features/chatbot/presentation/pages/chat_page.dart';
import 'package:threateye/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:threateye/features/notifications/presentation/pages/notifications_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

import 'route_names.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());

      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case RouteNames.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());

      case RouteNames.alerts:
        return MaterialPageRoute(builder: (_) => const AlertsPage());

      case RouteNames.alertDetail:
        return MaterialPageRoute(builder: (_) => const AlertDetailPage());

      case RouteNames.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsPage());

      case RouteNames.chatbot:
        return MaterialPageRoute(builder: (_) => const ChatPage());

      default:
        return null;
    }
  }
}
