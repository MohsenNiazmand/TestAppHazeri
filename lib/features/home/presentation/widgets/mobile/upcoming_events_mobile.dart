import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/assets.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/shared/presentation/widgets/primary_gap.dart';

class UpcomingEventsMobile extends HookConsumerWidget {
  const UpcomingEventsMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();

    useEffect(() {
      final timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (scrollController.hasClients) {
          double maxExtent = scrollController.position.maxScrollExtent;
          double currentOffset = scrollController.offset;

          if (currentOffset >= maxExtent) {
            scrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOut,
            );
          } else {
            scrollController.animateTo(
              maxExtent,
              duration: const Duration(seconds: 5),
              curve: Curves.linear,
            );
          }
        }
      });

      return timer.cancel;
    }, [scrollController]);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: dimen32),
      child: Column(
        children: [
          Gap.v16(),
          Row(
            children: [
              Text(
                context.tr.upcomingEvents,
                style: AppStyles().styleText_24_500().copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Gap.v4(),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            controller: scrollController,
            child: Row(
              children: [
                Image.asset(Assets.event1),
                Gap.h12(),
                Image.asset(Assets.event2),
              ],
            ),
          ),
          Gap.v56(),
        ],
      ),
    );
  }
}
