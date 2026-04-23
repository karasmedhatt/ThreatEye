import 'package:get_it/get_it.dart';

/// Global service locator instance.
/// All dependencies are registered here and resolved through [sl].
final GetIt sl = GetIt.instance;

/// Initializes all dependencies.
/// Call this once in [main] before [runApp].
Future<void> init() async {
  //=================================================
  // SERVICES
  //=================================================
  // Services will be registered here in future phases.
  // Example:
  // sl.registerLazySingleton<LocalNotificationService>(
  //   () => LocalNotificationService(),
  // );
  // sl.registerLazySingleton<SecureStorageService>(
  //   () => SecureStorageService(),
  // );

  //=================================================
  // NETWORK
  //=================================================
  // Dio and ApiClient will be registered here when API is ready.
  // Example:
  // sl.registerLazySingleton<Dio>(() => DioFactory.createDio());
  // sl.registerLazySingleton<ApiClient>(() => ApiClient(sl()));

  //=================================================
  // FEATURES — AUTH
  //=================================================
  // Will be registered in Phase 2.

  //=================================================
  // FEATURES — DASHBOARD
  //=================================================
  // Will be registered in Phase 3.

  //=================================================
  // FEATURES — ALERTS
  //=================================================
  // Will be registered in Phase 4.

  //=================================================
  // FEATURES — NOTIFICATIONS
  //=================================================
  // Will be registered in a future phase.

  //=================================================
  // FEATURES — CHATBOT
  //=================================================
  // Will be registered in a future phase.

  //=================================================
  // FEATURES — REPORTS
  //=================================================
  // Will be registered in a future phase.
}