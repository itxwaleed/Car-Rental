import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      height: 220,
      decoration: BoxDecoration(
        gradient: AppColors.heroBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded, size: 12, color: AppColors.accent),
                      const SizedBox(width: 4),
                      Text(
                        'Best Prices Guaranteed',
                        style: AppTextStyles.caption.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ).animate(onPlay: (c) => c.repeat()).shimmer(
                      duration: const Duration(seconds: 2),
                      color: Colors.white.withOpacity(0.06),
                    ),
                const SizedBox(height: 12),
                Text(
                  'Your Perfect\nRide Awaits',
                  style: AppTextStyles.headlineLarge.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  'Best car rental deals worldwide',
                  style: AppTextStyles.bodyLarge.copyWith(color: Colors.white.withOpacity(0.6)),
                ),
              ],
            ),
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withOpacity(0.2),
              ),
              child: Center(
                child: Transform.rotate(
                  angle: -0.15,
                  child: const Icon(
                    Icons.directions_car_rounded,
                    size: 48,
                    color: AppColors.accent,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: const Duration(milliseconds: 600)).slideY(begin: 0.2);
  }
}
