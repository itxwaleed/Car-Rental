// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/home/app_description_section.dart';
import '../../widgets/home/faq_section.dart';
import 'package:share_plus/share_plus.dart';
import 'widgets/rate_app_dialog.dart';
import 'widgets/contact_help_section.dart';
import 'widgets/app_privacy_section.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 140,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.primary,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: Text(
                'Settings',
                style: AppTextStyles.headlineLarge
                    .copyWith(color: AppColors.surface),
              ),
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.heroBg),
                child: Stack(
                  children: [
                    Positioned(
                      right: -50,
                      top: -50,
                      child: Icon(
                        Icons.settings_rounded,
                        size: 200,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('General'),
                  const SizedBox(height: 12),
                  _buildSettingsCard(
                    context,
                    icon: Icons.info_outline_rounded,
                    title: 'About App',
                    subtitle: 'Learn more about Car Rentals',
                    onTap: () {
                      _showBottomSheet(
                          context, 'About App', const AppDescriptionSection());
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildSettingsCard(
                    context,
                    icon: Icons.help_outline_rounded,
                    title: 'FAQ',
                    subtitle: 'Frequently asked questions',
                    onTap: () {
                      _showBottomSheet(context, 'FAQ', const FaqSection());
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildSettingsCard(
                    context,
                    icon: Icons.privacy_tip_outlined,
                    title: 'App Privacy',
                    subtitle: 'Data collection and usage details',
                    onTap: () {
                      _showBottomSheet(
                          context, 'App Privacy', const AppPrivacySection());
                    },
                  ),
                  const SizedBox(height: 32),
                  _buildSectionHeader('Support & Feedback'),
                  const SizedBox(height: 12),
                  _buildSettingsCard(
                    context,
                    icon: Icons.contact_support_outlined,
                    title: 'Contact & Help',
                    subtitle: 'Get in touch with support',
                    onTap: () {
                      _showBottomSheet(
                          context, 'Contact & Help', const ContactHelpSection());
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildSettingsCard(
                    context,
                    icon: Icons.share_rounded,
                    title: 'Share App',
                    subtitle: 'Share with your friends and family',
                    onTap: () {
                      final isIOS = Theme.of(context).platform == TargetPlatform.iOS;
                      final appUrl = isIOS ? AppConstants.appStoreUrl : AppConstants.playStoreUrl;
                      Share.share(
                        'Check out Car Rentals! The best way to rent premium cars. Download it now: $appUrl',
                        subject: 'Car Rentals App',
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildSettingsCard(
                    context,
                    icon: Icons.star_border_rounded,
                    title: 'Rate App',
                    subtitle: 'Leave a review on the App Store',
                    onTap: () {
                      RateAppDialog.show(context);
                    },
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title.toUpperCase(),
      style: AppTextStyles.labelLarge.copyWith(
        color: AppColors.textSecondary,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildSettingsCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTextStyles.titleMed),
                      const SizedBox(height: 4),
                      Text(subtitle,
                          style: AppTextStyles.bodySmall
                              .copyWith(color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded,
                    color: AppColors.textSecondary.withValues(alpha: 0.5)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showBottomSheet(BuildContext context, String title, Widget content) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: AppTextStyles.titleLarge),
                  IconButton(
                    icon: const Icon(Icons.close_rounded,
                        color: AppColors.textSecondary),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: content,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
