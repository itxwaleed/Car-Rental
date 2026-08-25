import 'package:go_router/go_router.dart';
import '../../screens/main/main_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/webview/webview_screen.dart';

import 'package:provider/provider.dart';
import '../../providers/webview_provider.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (_, __) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (_, __) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (_, __) => const MainScreen(),
    ),
    GoRoute(
      path: '/search-cars',
      builder: (context, __) => WebviewScreen(
        provider: context.read<SearchWebviewProvider>(),
      ),
    ),
    GoRoute(
      path: '/manage-booking',
      builder: (context, __) => WebviewScreen(
        url: 'https://customer.cartrawler.com/',
        provider: context.read<ManageBookingWebviewProvider>(),
      ),
    ),
    GoRoute(
      path: '/faqs-webview',
      builder: (context, __) => WebviewScreen(
        url: 'https://customer.cartrawler.com/faqs',
        provider: context.read<ManageBookingWebviewProvider>(),
      ),
    ),
  ],
);
