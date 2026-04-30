import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/assets.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/shared/presentation/widgets/custom_search_field.dart';
import 'package:test_app/shared/presentation/widgets/primary_gap.dart';

class HomeAppbarTablet extends HookConsumerWidget {
  const HomeAppbarTablet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      height: dimen128,
      color: cPrimary,
      padding: const EdgeInsets.symmetric(
        horizontal: dimen56,
        vertical: dimen20,
      ),

      child: Column(
        children: [
          buildLanguageAndDate(context),
          Gap.v6(),
          Row(
            children: [
              Row(
                children: [
                  SvgPicture.asset(Assets.appIcon),
                  Gap.h4(),
                  CustomSearchField(
                    width: MediaQuery.sizeOf(context).width - 200,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Row buildLanguageAndDate(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.asset(Assets.language),
            Gap.h8(),
            Text(
              context.tr.english,
              style: AppStyles().styleText_24_400().apply(color: cWhite),
            ),
          ],
        ),

        Text(
          context.tr.april2026,
          style: AppStyles().styleText_24_500().apply(color: cWhite),
        ),
      ],
    );
  }
}
