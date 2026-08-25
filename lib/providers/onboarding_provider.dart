import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';

class OnboardingProvider extends ChangeNotifier {
  final SharedPreferences prefs;
  static const _key = 'has_seen_onboarding';

  int _currentPage = 0;
  int get currentPage => _currentPage;

  bool get hasSeenOnboarding => prefs.getBool(_key) ?? false;

  OnboardingProvider({required this.prefs});

  void setPage(int index) {
    _currentPage = index;
    notifyListeners();
  }

  void nextPage(PageController controller, int totalPages) {
    if (_currentPage < totalPages - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  Future<void> completeOnboarding(BuildContext context) async {
    await prefs.setBool(_key, true);
    if (context.mounted) {
      context.go('/home');
    }
  }
}
