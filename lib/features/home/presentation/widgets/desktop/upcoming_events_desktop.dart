import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/assets.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/shared/presentation/widgets/primary_gap.dart';

class UpcomingEventsDesktop extends HookConsumerWidget {
  const UpcomingEventsDesktop({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: dimen72),
      child: Column(
        children: [
          Gap.v56(),
          Row(
            children: [
              Text(
                context.tr.upcomingEvents,
                style: AppStyles().styleText_36_700(),
              ),
            ],
          ),
          Row(
            children: [
              Image.asset(Assets.event1),
              Gap.h12(),
              Image.asset(Assets.event2),
            ],
          ),
          Gap.v56(),

        ],
      ),
    );
  }
}
