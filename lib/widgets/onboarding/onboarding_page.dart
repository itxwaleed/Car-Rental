import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../screens/onboarding/onboarding_page_data.dart';

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingPageData data;

  const OnboardingPageWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: data.iconBgColor.withOpacity(0.12),
          ),
          child: Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: data.iconBgColor.withOpacity(0.18),
              ),
              child: Center(
                child: Icon(data.icon, size: 40, color: data.iconBgColor),
              ),
            ),
          ),
        ).animate().scale(
              begin: const Offset(0.6, 0.6),
            ).fadeIn(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutBack,
            ),
        const SizedBox(height: 40),
        Text(
          data.title,
          style: AppTextStyles.headlineMed.copyWith(color: AppColors.textPrimary),
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: const Duration(milliseconds: 150)),
        const SizedBox(height: 16),
        Text(
          data.subtitle,
          style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textSecondary),
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: const Duration(milliseconds: 250)),
      ],
    );
  }
}
