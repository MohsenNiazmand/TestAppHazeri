import 'package:flutter/material.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/shared/presentation/widgets/primary_button.dart';

Widget buildSeeAllRestaurants(BuildContext context, VoidCallback onTap) {
  return PrimaryButton(
    onTap: onTap,
    text: context.tr.seeAllRestaurants,
    textStyle: AppStyles().styleText_24_500().apply(color: cLinkSec),
    backgroundColor: cGrey,
    foregroundColor: cLinkSec,
  );
}
