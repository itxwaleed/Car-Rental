import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/onboarding_provider.dart';
import '../../widgets/common/primary_button.dart';
import '../../widgets/onboarding/dot_indicator.dart';
import '../../widgets/onboarding/onboarding_page.dart';
import 'onboarding_page_data.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  final List<OnboardingPageData> pages = [
    OnboardingPageData(
      icon: Icons.directions_car_rounded,
      iconBgColor: AppColors.primary,
      title: 'Find Your Perfect Car',
      subtitle: 'Browse through our extensive fleet\nof premium vehicles for your journey.',
    ),
    OnboardingPageData(
      icon: Icons.location_on_rounded,
      iconBgColor: AppColors.primary,
      title: 'Pick Your Location',
      subtitle: 'Choose from thousands of locations\nworldwide for easy pickup and drop-off.',
    ),
    OnboardingPageData(
      icon: Icons.verified_user_rounded,
      iconBgColor: AppColors.primary,
      title: 'Secure Booking',
      subtitle: 'Book instantly and safely with our\nguaranteed best-price promise.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () => provider.completeOnboarding(context),
                    child: Text(
                      AppStrings.skip,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),
                Expanded(
                  flex: 7,
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: provider.setPage,
                    itemCount: pages.length,
                    itemBuilder: (_, i) => OnboardingPageWidget(data: pages[i]),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      DotIndicator(
                        count: pages.length,
                        current: provider.currentPage,
                        activeColor: AppColors.accent,
                        inactiveColor: AppColors.textSecondary.withOpacity(0.3),
                      ),
                      const SizedBox(height: 32),
                      PrimaryButton(
                        label: provider.currentPage == pages.length - 1
                            ? AppStrings.getStarted
                            : AppStrings.next,
                        onTap: () {
                          if (provider.currentPage == pages.length - 1) {
                            provider.completeOnboarding(context);
                          } else {
                            provider.nextPage(_pageController, pages.length);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
