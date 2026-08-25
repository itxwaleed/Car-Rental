import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_content.dart';
import '../../core/theme/app_text_styles.dart';

import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/webview_provider.dart';

class FaqSection extends StatelessWidget {
  const FaqSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Frequently Asked Questions (FAQ)',
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
        ).animate().fadeIn(),
        const SizedBox(height: 16),
        ...AppContent.faqs.map((faq) {
          int index = AppContent.faqs.indexOf(faq);
          return _buildFaqItem(faq['question'] ?? '', faq['answer'] ?? '', index);
        }),
        const SizedBox(height: 24),
        Center(
          child: TextButton(
            onPressed: () {
              context.read<ManageBookingWebviewProvider>().initController(
                url: 'https://customer.cartrawler.com/faqs',
              );
              context.push('/faqs-webview');
            },
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppColors.primary),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'View All FAQs',
                  style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.open_in_new_rounded, color: AppColors.primary, size: 18),
              ],
            ),
          ),
        ).animate(delay: const Duration(milliseconds: 400)).fadeIn(),
      ],
    );
  }

  Widget _buildFaqItem(String question, String answer, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: Theme(
          data: ThemeData(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: AppColors.accent,
          collapsedIconColor: AppColors.textSecondary,
          title: Text(
            question,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Text(
              answer,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: 200 + (index * 100)));
  }
}
