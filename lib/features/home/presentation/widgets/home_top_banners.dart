import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/assets.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/core/extensions/device_type_extension.dart';
import 'package:test_app/shared/domain/enums/enums.dart';
import 'package:test_app/shared/presentation/widgets/primary_circle.dart';
import 'package:test_app/shared/presentation/widgets/primary_gap.dart';
import 'package:test_app/shared/presentation/widgets/primary_rectangle.dart';

class HomeTopBanners extends HookConsumerWidget {
  const HomeTopBanners({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deviceType = context.deviceType;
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

    int itemsPerPage;
    switch (deviceType) {
      case DeviceTypeEnum.desktop:
        itemsPerPage = 4;
        break;
      case DeviceTypeEnum.tablet:
        itemsPerPage = 3;
        break;
      case DeviceTypeEnum.mobile:
        itemsPerPage = 2;
        break;
    }

    final totalPages = (banners.length / itemsPerPage).ceil();

    // Timer logic for switching every 3 seconds
    useEffect(() {
      final timer = Timer.periodic(const Duration(seconds: 3), (timer) {
        if (bannerController.hasClients) {
          int nextPage = (currentPage.value + 1) % totalPages;
          bannerController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
      });
      return timer.cancel; // Cleanup timer on dispose
    }, [totalPages]);
    return Stack(
      children: [
        SizedBox(
          width: MediaQuery.sizeOf(context).width,
          child: Image.asset(Assets.topBackground, fit: BoxFit.cover),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(dimen72, dimen64, dimen72, 0),
          child: Column(
            children: [
              // Header Row (Live Events + Date)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const PrimaryCircle(color: cPrimary, size: dimen12),
                          Gap.h4(),
                          Text(
                            context.tr.liveEvents0,
                            style: AppStyles().styleText_24_400(),
                          ),
                        ],
                      ),
                      Gap.v4(),
                      Row(
                        children: [
                          PrimaryRectangle(
                            color: cWhite,
                            width: dimen48,
                            height: dimen48,
                            radius: dimen12,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '21',
                                  style: AppStyles().styleText_16_600(),
                                ),
                                Text(
                                  'Today',
                                  style: AppStyles().styleText_11_500().apply(
                                    color: cPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Gap.h8(),
                          Text(
                            context.tr.april2026,
                            style: AppStyles().styleText_36_700(),
                          ),
                        ],
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      context.tr.showMore,
                      style: AppStyles().styleText_24_500().apply(color: cLink),
                    ),
                  ),
                ],
              ),
              Gap.v20(),

              SizedBox(
                height: 375,
                child: PageView.builder(
                  controller: bannerController,
                  itemCount: totalPages,
                  onPageChanged: (index) => currentPage.value = index,
                  itemBuilder: (context, pageIndex) {
                    int start = pageIndex * itemsPerPage;
                    int end = (start + itemsPerPage < banners.length)
                        ? start + itemsPerPage
                        : banners.length;

                    List<String> pageItems = banners.sublist(start, end);

                    return Row(
                      children: pageItems.map((assetPath) {
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: dimen12,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(dimen16),
                              child: Image.asset(assetPath, fit: BoxFit.fill),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
              Gap.v24(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(totalPages, (index) {
                  bool isActive = currentPage.value == index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    margin: const EdgeInsets.symmetric(horizontal: dimen4),
                    height: dimen12,
                    width: isActive ? dimen24 : dimen12,
                    decoration: BoxDecoration(
                      color: isActive ? cPrimary : cPageIndicator,
                      borderRadius: BorderRadius.circular(dimen16),
                    ),
                  );
                }),
              ),
              Gap.v40(),
            ],
          ),
        ),
      ],
    );
  }
}
