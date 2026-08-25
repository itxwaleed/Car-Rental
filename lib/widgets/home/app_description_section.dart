import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_content.dart';
import '../../core/theme/app_text_styles.dart';

class AppDescriptionSection extends StatelessWidget {
  const AppDescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About Car Rentals App',
          style:
              AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
        ).animate().fadeIn(),
        const SizedBox(height: 16),
        Text(
          AppContent.aboutUsText,
          style: AppTextStyles.bodyMedium
              .copyWith(color: AppColors.textSecondary, height: 1.6),
        ).animate(delay: const Duration(milliseconds: 100)).fadeIn(),
      ],
    );
  }
}
