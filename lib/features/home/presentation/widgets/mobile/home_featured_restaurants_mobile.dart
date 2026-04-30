import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/assets.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/features/home/data/models/food.dart';
import 'package:test_app/features/home/presentation/widgets/food_item.dart';
import 'package:test_app/features/home/presentation/widgets/restaurant_item.dart';
import 'package:test_app/features/home/presentation/widgets/see_all_restaurants.dart';
import 'package:test_app/shared/presentation/widgets/primary_gap.dart';
import 'package:test_app/shared/presentation/widgets/primary_rectangle.dart';

import '../menu_item.dart';

class FeaturedRestaurantsMobile extends HookConsumerWidget {
  const FeaturedRestaurantsMobile({super.key});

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

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: dimen32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap.v16(),
          Text(
            context.tr.featuredRestaurants,
            style: AppStyles().styleText_24_500().copyWith(fontWeight: FontWeight.w700),
          ),
          Gap.v12(),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ...List.generate(
                  restaurantsMap.length,
                  (index) => buildRestaurantItem(
                    () => selectedRestaurant.value = restaurantsMap.keys
                        .toList()[index],
                    selectedRestaurant.value ==
                        restaurantsMap.keys.toList()[index],
                    restaurantsMap.values.toList()[index],
                    restaurantsMap.keys.toList()[index],
                  ),
                ),
                buildSeeAllRestaurants(context, () {}),
              ],
            ),
          ),
          Gap.v16(),
          PrimaryRectangle(
            width: MediaQuery.sizeOf(context).width,
            color: cGreySec,
            padding: const EdgeInsets.all(dimen20),
            radius: dimen40,
            child: Column(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      ...List.generate(
                        menuMap.length,
                        (index) => buildMenuItem(
                          () => selectedMenu.value = menuMap.keys
                              .toList()[index],
                          selectedMenu.value == menuMap.keys.toList()[index],
                          menuMap.values.toList()[index],
                          menuMap.keys.toList()[index],
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          context.tr.showMore,
                          style: AppStyles().styleText_24_500().apply(
                            color: cLink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap.v20(),
                SizedBox(
                  height: 268,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => buildFoodItem(
                      context: context,
                      asset: foods[index].asset,
                      name: foods[index].name,
                      price: foods[index].price,
                      priceOf: foods[index].priceOf,
                      offer: foods[index].offer,
                    ),
                    separatorBuilder: (_, __) => Gap.h24(),
                    itemCount: foods.length,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
