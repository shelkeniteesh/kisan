import 'package:flutter/material.dart';
import 'package:kisan/core/navigation/app_router.dart';
import 'package:kisan/core/theme/app_theme.dart';
import 'package:kisan/di/injection.dart';

void main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Setup dependency injection
  setupDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Kisan',
      theme: AppTheme.lightTheme, // Use the defined light theme
      routerConfig: getIt<AppRouter>().router, // Use the router from AppRouter
      debugShowCheckedModeBanner: false, // Remove debug banner
    );
  }
}
