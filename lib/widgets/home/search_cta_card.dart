import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/webview_provider.dart';
import '../common/primary_button.dart';

class SearchCTACard extends StatelessWidget {
  const SearchCTACard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.readyToFind,
                        style: AppTextStyles.titleMed.copyWith(color: AppColors.textPrimary),
                      ),
                      Text(
                        AppStrings.compareDealsInstantly,
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.accentLight,
                  ),
                  child: const Icon(Icons.search_rounded, size: 24, color: AppColors.accent),
                ),
              ],
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: AppStrings.searchCarsNow,
              icon: Icons.arrow_forward_rounded,
              onTap: () {
                context.read<SearchWebviewProvider>().initController();
                context.push('/search-cars');
              },
            ),
          ],
        ),
      ).animate(delay: const Duration(milliseconds: 400)).fadeIn().slideY(begin: 0.2),
    );
  }
}
