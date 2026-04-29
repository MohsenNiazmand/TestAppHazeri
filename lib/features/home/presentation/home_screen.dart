import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/features/home/presentation/widgets/home_appbar.dart';
import 'package:test_app/features/home/presentation/widgets/home_featured_restaurants.dart';
import 'package:test_app/features/home/presentation/widgets/home_top_banners.dart';
import 'package:test_app/features/home/presentation/widgets/upcoming_events.dart';
import 'package:test_app/shared/presentation/widgets/primary_max_width.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return  Scaffold(
      backgroundColor: cGreySec,
      body: SingleChildScrollView(
        child: Center(
          child: PrimaryMaxWidth(
            child: Container(
              color: cWhite,
              child: const Column(
                children: [
                  HomeAppbar(),
                  HomeTopBanners(),
                  FeaturedRestaurants(),
                  UpcomingEvents(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
