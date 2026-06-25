import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'app.dart';
import 'config/app_config.dart';
import 'core/services/local_storage_service.dart';
import 'core/services/secure_storage_service.dart';

/// Bootstrap the application with the given environment
Future<void> bootstrap(AppEnvironment environment) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize app configuration
  await AppConfig.initialize(environment);

  // Initialize core services
  await LocalStorageService.instance.init();
  await SecureStorageService.instance.init();

  // Run the app
  runApp(const ProviderScope(child: App()));
}
