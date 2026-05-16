import 'package:get_it/get_it.dart';

/// Global service locator instance.
/// All dependencies are registered here and resolved through [sl].
final GetIt sl = GetIt.instance;

/// Initializes all dependencies.
/// Call this once in [main] before [runApp].
Future<void> init() async {}
