import 'package:flutter/material.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/shared/presentation/widgets/primary_gap.dart';

Widget buildMenuItem(
  VoidCallback onTap,
  bool isSelected,
  String asset,
  String name,
) {
  return InkWell(
    onTap: onTap,
    splashColor: Colors.transparent,

    child: AnimatedContainer(
      height: 110,
      width: 100,
      margin: const EdgeInsets.only(right: dimen12),
      duration: Durations.short3,
      decoration: BoxDecoration(
        color: isSelected ? cPrimary : Colors.transparent,
        borderRadius: BorderRadius.circular(dimen20),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(asset),
          Gap.v4(),
          Text(
            name,
            style: isSelected
                ? AppStyles().styleText_10_700().apply(color: cWhite)
                : AppStyles().styleText_10_700(),
          ),
        ],
      ),
    ),
  );
}
