import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/config/l10n/app_localization_helper.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/core/constants/assets.dart';
import 'package:test_app/core/constants/colors.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/core/extensions/device_type_extension.dart';
import 'package:test_app/shared/domain/enums/enums.dart';

class CustomSearchField extends HookConsumerWidget {
  final TextEditingController? controller;
  final Function(String)? onChanged;

  const CustomSearchField({super.key, this.controller, this.onChanged});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final deviceType=context.deviceType;

    return Container(
      height: dimen48,
      width:(deviceType==DeviceTypeEnum.mobile) ? dimen248 :(deviceType==DeviceTypeEnum.tablet) ? dimen362 : dimen512,
      decoration: BoxDecoration(
        color: cPrimaryDark,
        borderRadius: BorderRadius.circular(dimen40),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppStyles().styleText_14_500().apply(color: cWhite),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          hintText: context.tr.search,
          hintStyle:AppStyles().styleText_16_600().apply(color: cWhite),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: dimen16,
            vertical: dimen12,
          ),
          border: InputBorder.none,
          suffixIcon: SizedBox(
              child: SvgPicture.asset(Assets.search,fit: BoxFit.none,)),
        ),
      ),
    );
  }
}
