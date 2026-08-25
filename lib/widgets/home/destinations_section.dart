import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_content.dart';
import '../../core/theme/app_text_styles.dart';

class DestinationsSection extends StatelessWidget {
  const DestinationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Popular Destinations'),
        const SizedBox(height: 16),
        _buildWrapChips(AppContent.popularDestinations),
        const SizedBox(height: 32),
        _buildSectionTitle('Popular Airport Car Rentals'),
        const SizedBox(height: 16),
        _buildWrapChips(AppContent.popularAirports),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
    ).animate().fadeIn();
  }

  Widget _buildWrapChips(List<String> items) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: items.map((item) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(
            item,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ).animate().fadeIn().scale(delay: const Duration(milliseconds: 100));
      }).toList(),
    );
  }
}
