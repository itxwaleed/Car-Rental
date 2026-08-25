import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AppPrivacySection extends StatelessWidget {
  const AppPrivacySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'App Privacy',
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
        ).animate().fadeIn(),
        const SizedBox(height: 8),
        Text(
          'At Car Rentals, we are committed to protecting your privacy and being transparent about how your data is used. This section explains what information may be collected when you use the app and how it helps us deliver a better experience.',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ).animate(delay: const Duration(milliseconds: 50)).fadeIn(),
        const SizedBox(height: 24),

        // Data Linked to You Card
        _buildPrivacyCard(
          title: 'Data Linked to You',
          subtitle: 'The following information may be collected and associated with your identity:',
          icon: Icons.person_pin_rounded,
          iconColor: Colors.blue,
          items: [
            {
              'title': 'Contact Information',
              'desc': 'Your name, email address, and phone number may be used when making a booking or contacting support.',
            },
            {
              'title': 'Booking Details',
              'desc': 'Information related to your reservations, including past and current bookings.',
            },
            {
              'title': 'Approximate Location',
              'desc': 'Your general location (such as based on IP address) may be used to show relevant car rental options, pricing, and nearby locations.',
            },
            {
              'title': 'Search Activity',
              'desc': 'Details of your searches within the app, such as pickup locations, travel dates, and vehicle preferences.',
            },
          ],
          delayIndex: 0,
        ),
        const SizedBox(height: 16),

        // Data Not Linked to You Card
        _buildPrivacyCard(
          title: 'Data Not Linked to You',
          subtitle: 'The following information may be collected but is not directly linked to your identity:',
          icon: Icons.person_outline_rounded,
          iconColor: AppColors.textSecondary,
          items: [
            {
              'title': 'Payment Information',
              'desc': 'Payments are processed securely by trusted third-party providers. We do not store your full payment details.',
            },
            {
              'title': 'Device Information',
              'desc': 'Basic technical data such as device type, browser type, and IP address.',
            },
            {
              'title': 'App Usage',
              'desc': 'General interaction data, including pages viewed, features used, and in-app activity.',
            },
            {
              'title': 'Diagnostics',
              'desc': 'Crash reports and performance data used to improve app stability and reliability.',
            },
          ],
          delayIndex: 1,
        ),
        const SizedBox(height: 20),

        // Third-Party Services
        _buildInfoBlock(
          title: 'Third-Party Services',
          desc: 'To complete bookings, Car Rentals works with trusted partners such as CarTrawler. These providers may process your data independently in accordance with their own privacy policies.',
          icon: Icons.handshake_outlined,
          delayIndex: 2,
        ),
        const SizedBox(height: 16),

        // How We Use Your Data
        _buildInfoBlock(
          title: 'How We Use Your Data',
          desc: 'Your data is used to:\n• Process bookings and provide rental services\n• Assist with customer support and manage reservations\n• Improve app performance and user experience\n• Maintain security and prevent fraud',
          icon: Icons.insights_rounded,
          delayIndex: 3,
        ),
        const SizedBox(height: 16),

        // Tracking
        _buildInfoBlock(
          title: 'Tracking',
          desc: 'Car Rentals does not use your data for cross-app or third-party advertising tracking.',
          icon: Icons.track_changes_rounded,
          delayIndex: 4,
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildPrivacyCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required List<Map<String, String>> items,
    required int delayIndex,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.titleMed.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            const Divider(height: 24, color: AppColors.border),
            ...items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 4.0),
                      child: Icon(
                        Icons.circle_rounded,
                        size: 6,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title']!,
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item['desc']!,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    ).animate(delay: Duration(milliseconds: 100 + (delayIndex * 80))).fadeIn().slideY(begin: 0.05);
  }

  Widget _buildInfoBlock({
    required String title,
    required String desc,
    required IconData icon,
    required int delayIndex,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.titleMed.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    desc,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: Duration(milliseconds: 100 + (delayIndex * 80))).fadeIn().slideY(begin: 0.05);
  }
}
