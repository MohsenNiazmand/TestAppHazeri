import 'package:flutter/material.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/shared/presentation/widgets/primary_button.dart';
import 'package:test_app/shared/presentation/widgets/primary_gap.dart';
import 'package:test_app/shared/presentation/widgets/primary_rectangle.dart';

Widget buildFoodItem({
  required BuildContext context,
  required String asset,
  required String name,
  required String price,
  String? priceOf,
  String? offer,
}) {
  return PrimaryRectangle(
    height: 268,
    width: 290,
    padding: const EdgeInsets.all(dimen12),
    radius: dimen24,
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              offer ?? '',
              style: AppStyles().styleText_14_400().apply(color: cTextOffer),
            ),
          ],
        ),
        Gap.v4(),
        Image.asset(asset),
        Row(
          children: [
            Text(name, style: AppStyles().styleText_16_700()),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                PrimaryRectangle(
                  height: 29,
                  color: cBadge,
                  radius: dimen24,
                  padding: const EdgeInsets.symmetric(horizontal: dimen12),
                  child: Center(
                    child: Text(price, style: AppStyles().styleText_16_600()),
                  ),
                ),
                Gap.h8(),
                Text(
                  priceOf ?? '',
                  style: AppStyles().styleText_14_400().copyWith(
                    color: cTextPriceOf,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: cTextPriceOf,
                  ),
                ),
              ],
            ),
            PrimaryButton(
              onTap: (){},
              text: context.tr.add,
              height: 43,
              textStyle: AppStyles().styleText_14_500().copyWith(color: cAdd),
              backgroundColor: cWhite,
              foregroundColor: cAdd,
            ),
          ],
        ),
      ],
    ),
  );
}
