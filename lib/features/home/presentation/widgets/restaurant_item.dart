

import 'package:flutter/material.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/shared/presentation/widgets/primary_gap.dart';

Widget buildRestaurantItem(
    VoidCallback onTap,
    bool isSelected,
    String asset,
    String name,
    ) {
  return InkWell(
    onTap: onTap,
    splashColor: Colors.transparent,

    child: AnimatedContainer(
      height: dimen64,
      padding: const EdgeInsets.only(left: dimen8, right: dimen16),
      margin: const EdgeInsets.only( right: dimen12),
      duration: Durations.short3,
      decoration: BoxDecoration(
        color: isSelected ? cRedBackground : cGrey,
        borderRadius: BorderRadius.circular(dimen56),
        border: isSelected
            ? BoxBorder.all(color: cPrimary, width: isSelected ? 1 : 0)
            : null,
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(asset),
          Gap.h8(),
          Text(
            name,
            style: isSelected
                ? AppStyles().styleText_16_700()
                : AppStyles().styleText_16_400(),
          ),
        ],
      ),
    ),
  );
}