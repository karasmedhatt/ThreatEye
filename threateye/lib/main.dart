import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
<<<<<<< HEAD
=======
import 'package:firebase_core/firebase_core.dart';
>>>>>>> 8d0ca86b8a80d6500e843b627a71fc382186387d
import 'package:threateye/config/router/route_names.dart';
import 'package:threateye/config/theme/app_theme.dart';
import 'package:threateye/core/services/navigation_service.dart';
import 'config/router/app_router.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
<<<<<<< HEAD
=======

  // تهيئة فايربيس يجب أن تحدث هنا، قبل أي شيء آخر
  //cd threateyeawait Firebase.initializeApp();

>>>>>>> 8d0ca86b8a80d6500e843b627a71fc382186387d
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF0A0E1A),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
<<<<<<< HEAD
  await di.init();
=======

  await di.init();

>>>>>>> 8d0ca86b8a80d6500e843b627a71fc382186387d
  runApp(const CypherGuardApp());
}

class CypherGuardApp extends StatelessWidget {
  const CypherGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CypherGuard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      navigatorKey: NavigationService.navigatorKey,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: RouteNames.splash,
    );
  }
}
