import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'providers/onboarding_provider.dart';
import 'providers/webview_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => OnboardingProvider(prefs: prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => SearchWebviewProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => ManageBookingWebviewProvider(),
        ),
      ],
      child: CarRentalsApp(),
    ),
  );
}

class CarRentalsApp extends StatelessWidget {
  const CarRentalsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Car Rentals App',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
