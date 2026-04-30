import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/core/constants/assets.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/features/home/data/models/food.dart';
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
    final restaurantsMap = {
      context.tr.kfc: Assets.kfc,
      context.tr.mcDonalds: Assets.mcDonalds,
      context.tr.burgerKing: Assets.burgerKing,
      context.tr.domino: Assets.domino,
    };
    final selectedRestaurant = useState(context.tr.kfc);

    final menuMap = {
      context.tr.boxMaster: Assets.boxMaster,
      context.tr.chicken: Assets.chicken,
      context.tr.burger: Assets.burger,
      context.tr.drinks: Assets.drinks,
      context.tr.sides: Assets.sides,
    };
    final selectedMenu = useState(context.tr.boxMaster);

    final foods = [
      Food(
        name: context.tr.tendersCombo,
        price: '2.800',
        asset: Assets.tendersCombo1,
        offer: '30% offer',
        priceOf: '2.200',
      ),
      Food(
        name: context.tr.tendersCombo,
        price: '1.200',
        asset: Assets.tendersCombo2,
      ),
      Food(
        name: context.tr.tendersCombo,
        price: '1.800',
        asset: Assets.tendersCombo1,
        offer: '30% offer',
        priceOf: '1.200',
      ),
      Food(
        name: context.tr.tendersCombo,
        price: '3.100',
        asset: Assets.tendersCombo4,
      ),
      Food(
        name: context.tr.tendersCombo,
        price: '1.100',
        asset: Assets.tendersCombo5,
        offer: '30% offer',
        priceOf: '1.000',
      ),
    ];

    final bannerController = usePageController();

    final currentPage = useState(0);

    final banners = [
      Assets.banner1,
      Assets.banner2,
      Assets.banner3,
      Assets.banner4,

      Assets.banner2,
      Assets.banner4,
      Assets.banner3,
      Assets.banner1,

      Assets.banner3,
      Assets.banner1,
      Assets.banner2,
      Assets.banner4,
    ];

    Container buildHomeDesktop() {
      return Container(
        color: cWhite,
        child: Column(
          children: [
            const HomeAppbarDesktop(),
            HomeTopBannersDesktop(banners, currentPage, bannerController),
            FeaturedRestaurantsDesktop(
              restaurantsMap,
              menuMap,
              foods,
              selectedRestaurant,
              selectedMenu,
            ),
            const UpcomingEventsDesktop(),
          ],
        ),
      );
    }

    Container buildHomeTablet() {
      return Container(
        color: cWhite,
        child: Column(
          children: [
            const HomeAppbarTablet(),
            HomeTopBannersTablet(banners, currentPage, bannerController),
            FeaturedRestaurantsTablet(
              restaurantsMap,
              menuMap,
              foods,
              selectedRestaurant,
              selectedMenu,
            ),
            const UpcomingEventsTablet(),
          ],
        ),
      );
    }

    Container buildHomeMobile() {
      return Container(
        color: cWhite,
        child: Column(
          children: [
            const HomeAppbarMobile(),
            HomeTopBannersMobile(banners, currentPage, bannerController),
            FeaturedRestaurantsMobile(
              restaurantsMap,
              menuMap,
              foods,
              selectedRestaurant,
              selectedMenu,
            ),
            const UpcomingEventsMobile(),
          ],
        ),
      );
    }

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
}
