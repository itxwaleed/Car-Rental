import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/home/custom_app_bar.dart';
import '../../widgets/home/hero_banner.dart';
import '../../widgets/home/search_cta_card.dart';
import '../../widgets/home/manage_booking_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: CustomAppBar()),
          const SliverToBoxAdapter(child: HeroBanner()),
          // const SliverToBoxAdapter(child: SizedBox(height: 24)),
          // const SliverToBoxAdapter(child: StatsRow()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(child: SearchCTACard()),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          const SliverToBoxAdapter(child: ManageBookingCard()),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}
