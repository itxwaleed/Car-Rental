import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: const _StatCard(
              value: '500+',
              label: 'Cars',
              icon: Icons.directions_car_rounded,
            ).animate().fadeIn().slideY(begin: 0.3),
          ),
          Expanded(
            child: const _StatCard(
              value: '50+',
              label: 'Cities',
              icon: Icons.location_on_rounded,
            ).animate(delay: const Duration(milliseconds: 100)).fadeIn().slideY(begin: 0.3),
          ),
          Expanded(
            child: const _StatCard(
              value: '4.9★',
              label: 'Rating',
              icon: Icons.star_rounded,
            ).animate(delay: const Duration(milliseconds: 200)).fadeIn().slideY(begin: 0.3),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.accentLight,
            ),
            child: Icon(icon, size: 18, color: AppColors.accent),
          ),
          const SizedBox(height: 8),
          Text(value, style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary)),
          Text(label, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
