import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/features/home/presentation/widgets/desktop/home_appbar_desktop.dart';
import 'package:test_app/features/home/presentation/widgets/desktop/home_featured_restaurants_desktop.dart';
import 'package:test_app/features/home/presentation/widgets/desktop/home_top_banners_desktop.dart';
import 'package:test_app/features/home/presentation/widgets/desktop/upcoming_events_desktop.dart';
import 'package:test_app/features/home/presentation/widgets/mobile/home_appbar_mobile.dart';
import 'package:test_app/features/home/presentation/widgets/mobile/home_featured_restaurants_mobile.dart';
import 'package:test_app/features/home/presentation/widgets/mobile/home_top_banners_mobile.dart';
import 'package:test_app/features/home/presentation/widgets/mobile/upcoming_events_mobile.dart';
import 'package:test_app/features/home/presentation/widgets/tablet/home_appbar_tablet.dart';
import 'package:test_app/features/home/presentation/widgets/tablet/home_featured_restaurants_tablet.dart';
import 'package:test_app/features/home/presentation/widgets/tablet/home_top_banners_tablet.dart';
import 'package:test_app/features/home/presentation/widgets/tablet/upcoming_events_tablet.dart';
import 'package:test_app/shared/presentation/widgets/primary_max_width.dart';
import 'package:test_app/shared/presentation/widgets/primary_view_port.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: cGreySec,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: PrimaryMaxWidth(
              child: PrimaryViewPort(
                desktop: buildHomeDesktop(),
                tablet: buildHomeTablet(),
                mobile: buildHomeMobile(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Container buildHomeDesktop() {
    return Container(
      color: cWhite,
      child: const Column(
        children: [
          HomeAppbarDesktop(),
          HomeTopBannersDesktop(),
          FeaturedRestaurantsDesktop(),
          UpcomingEventsDesktop(),
        ],
      ),
    );
  }

  Container buildHomeTablet() {
    return Container(
      color: cWhite,
      child: const Column(
        children: [
          HomeAppbarTablet(),
          HomeTopBannersTablet(),
          FeaturedRestaurantsTablet(),
          UpcomingEventsTablet(),
        ],
      ),
    );
  }

  Container buildHomeMobile() {
    return Container(
      color: cWhite,
      child: const Column(
        children: [
          HomeAppbarMobile(),
          HomeTopBannersMobile(),
          FeaturedRestaurantsMobile(),
          UpcomingEventsMobile(),
        ],
      ),
    );
  }
}
