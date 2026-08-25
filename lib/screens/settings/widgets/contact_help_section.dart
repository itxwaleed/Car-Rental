// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ContactHelpSection extends StatelessWidget {
  const ContactHelpSection({super.key});

  // ─── Email with prefilled subject + body ───────────────────────────────────
  Future<void> _launchEmail(BuildContext context) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'info@carrentalchoice.com',
      queryParameters: {
        'subject': 'Car Rentals App – Support Enquiry',
        'body':
            'Hello Car Rentals Support Team,\n\nI need assistance with the following:\n\n[Describe your issue or question here]\n\nBooking Reference (if applicable): \n\nThank you,\n',
      },
    );
    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      } else {
        if (context.mounted) _showSnackBar(context, 'Could not open email app.');
      }
    } catch (_) {
      if (context.mounted) _showSnackBar(context, 'Could not open email app.');
    }
  }

  // ─── Phone: show action sheet with Call + Copy ─────────────────────────────
  void _showPhoneOptions(BuildContext context, String phoneNumber) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _PhoneActionSheet(phoneNumber: phoneNumber),
    );
  }

  // ─── Snackbar helper ───────────────────────────────────────────────────────
  void _showSnackBar(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: AppTextStyles.bodySmall.copyWith(color: Colors.white)),
        backgroundColor: AppColors.textPrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  // ─── Section title ─────────────────────────────────────────────────────────
  Widget _buildSectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(width: 10),
        Text(
          title,
          style: AppTextStyles.titleMed.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ─── Email card ────────────────────────────────────────────────────────────
  Widget _buildEmailCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _launchEmail(context),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.alternate_email_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'info@carrentalchoice.com',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Tap to send a pre-filled support email',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.send_rounded,
                  size: 16,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate(delay: const Duration(milliseconds: 100)).fadeIn().slideX(begin: 0.05);
  }

  // ─── Phone number row ──────────────────────────────────────────────────────
  Widget _buildPhoneRow(BuildContext context, String num) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showPhoneOptions(context, num),
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 4),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.phone_rounded,
                    color: AppColors.primary,
                    size: 14,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    num,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.call_rounded, size: 12, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(
                        'Call',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Phone support cards ───────────────────────────────────────────────────
  List<Widget> _buildPhoneSupportList(BuildContext context) {
    final List<Map<String, dynamic>> phoneSupports = [
      {
        'country': 'United States',
        'numbers': ['+1 855 454 9316', '+1 646 845 1888'],
        'hours': 'Available 24 hours a day, 7 days a week',
      },
      {
        'country': 'United Kingdom',
        'numbers': ['+44 203582 8218'],
        'hours': 'Available 24 hours a day, 7 days a week',
      },
      {
        'country': 'Canada',
        'numbers': ['+1 855 454 9316'],
        'hours': 'Available 24 hours a day, 7 days a week',
      },
      {
        'country': 'Germany',
        'numbers': ['0800 181 3949', '+49 692 995 71149'],
        'hours': 'Mon–Sun: 8am – 8pm CET',
      },
      {
        'country': 'France',
        'numbers': ['00 33 1 70613014'],
        'hours': 'Mon–Sun: 8am – 8pm CET',
      },
      {
        'country': 'Spain',
        'numbers': ['00 34 93 181 5659'],
        'hours': 'Mon–Sun: 8am – 8pm CET',
      },
      {
        'country': 'Netherlands',
        'numbers': ['0031 7077 09339'],
        'hours': 'Mon–Sun: 8am – 8pm CET',
      },
    ];

    return phoneSupports.map((info) {
      final int index = phoneSupports.indexOf(info);
      final String country = info['country'];
      final List<String> numbers = List<String>.from(info['numbers']);
      final String hours = info['hours'];
      final bool is24h = hours.contains('24 hours');

      return Container(
        margin: const EdgeInsets.only(bottom: 12),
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
              // Country + badge row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    country,
                    style: AppTextStyles.titleMed.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: is24h
                          ? AppColors.success.withOpacity(0.1)
                          : AppColors.background,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      is24h ? '24/7' : 'Business Hours',
                      style: AppTextStyles.caption.copyWith(
                        color: is24h ? AppColors.success : AppColors.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                hours,
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
              ),
              const Divider(height: 20, color: AppColors.border),
              // Phone rows
              ...numbers.map((num) => _buildPhoneRow(context, num)),
            ],
          ),
        ),
      ).animate(delay: Duration(milliseconds: 150 + (index * 40))).fadeIn().slideX(begin: 0.05);
    }).toList();
  }

  // ─── Main build ────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact & Help',
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
        ).animate().fadeIn(),
        const SizedBox(height: 8),
        Text(
          'Need assistance with your booking or have a question about the Car Rentals App? Our support team is here to help.',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ).animate(delay: const Duration(milliseconds: 50)).fadeIn(),
        const SizedBox(height: 24),

        _buildSectionTitle(Icons.email_outlined, 'Email Support'),
        const SizedBox(height: 12),
        _buildEmailCard(context),
        const SizedBox(height: 28),

        _buildSectionTitle(Icons.phone_in_talk_outlined, 'Phone Support'),
        const SizedBox(height: 12),
        ..._buildPhoneSupportList(context),
      ],
    );
  }
}

// ─── Phone Action Sheet ────────────────────────────────────────────────────────
class _PhoneActionSheet extends StatelessWidget {
  final String phoneNumber;
  const _PhoneActionSheet({required this.phoneNumber});

  Future<void> _call() async {
    final String clean = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
    final Uri uri = Uri(scheme: 'tel', path: clean);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),

          // Phone number display
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.phone_rounded, color: AppColors.primary, size: 20),
                const SizedBox(width: 10),
                Text(
                  phoneNumber,
                  style: AppTextStyles.titleMed.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Action buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                // Call button
                Expanded(
                  child: _ActionButton(
                    icon: Icons.call_rounded,
                    label: 'Call Now',
                    color: AppColors.primary,
                    textColor: Colors.white,
                    onTap: () async {
                      Navigator.pop(context);
                      await _call();
                    },
                  ),
                ),
                const SizedBox(width: 12),
                // Copy button
                Expanded(
                  child: _ActionButton(
                    icon: Icons.copy_rounded,
                    label: 'Copy Number',
                    color: AppColors.background,
                    textColor: AppColors.textPrimary,
                    borderColor: AppColors.border,
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: phoneNumber));
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Number copied!',
                            style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
                          ),
                          backgroundColor: AppColors.textPrimary,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          margin: const EdgeInsets.all(16),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Cancel
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

// ─── Reusable action button ────────────────────────────────────────────────────
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color textColor;
  final Color? borderColor;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.textColor,
    this.borderColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: borderColor != null ? Border.all(color: borderColor!) : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: textColor, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.labelLarge.copyWith(color: textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
