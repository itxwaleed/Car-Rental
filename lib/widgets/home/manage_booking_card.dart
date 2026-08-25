import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/webview_provider.dart';
import '../common/primary_button.dart';

class ManageBookingCard extends StatelessWidget {
  const ManageBookingCard({super.key});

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
                        AppStrings.manageBookingTitle,
                        style: AppTextStyles.titleMed.copyWith(color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppStrings.manageBookingSubtitle,
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withOpacity(0.1),
                  ),
                  child: const Icon(Icons.event_note_rounded, size: 24, color: AppColors.primary),
                ),
              ],
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: AppStrings.manageBookingBtn,
              icon: Icons.arrow_forward_rounded,
              onTap: () {
                context.read<ManageBookingWebviewProvider>().initController(
                  url: 'https://customer.cartrawler.com/',
                );
                context.push('/manage-booking');
              },
            ),
          ],
        ),
      ).animate(delay: const Duration(milliseconds: 500)).fadeIn().slideY(begin: 0.2),
    );
  }
}
