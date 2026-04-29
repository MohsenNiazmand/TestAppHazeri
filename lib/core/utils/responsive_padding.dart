import 'package:flutter/material.dart';
import 'package:test_app/core/constants/dimensions.dart';
import 'package:test_app/shared/domain/enums/enums.dart';

/// Generates responsive padding based on device type.
/// Mobile: 32px horizontal, Tablet: 72px, Desktop: 176px.
EdgeInsets responsivePadding(DeviceTypeEnum deviceType,
    {bool defaultVerticalPadding = false,}) {
  return deviceType == DeviceTypeEnum.mobile
      ? EdgeInsets.symmetric(
          vertical: defaultVerticalPadding ? dimen32 : 0,
          horizontal: dimen32,
        )
      : deviceType == DeviceTypeEnum.tablet
          ? EdgeInsets.symmetric(
              vertical: defaultVerticalPadding ? dimen32 : 0,
              horizontal: dimen72,
            )
          : EdgeInsets.symmetric(
              vertical: defaultVerticalPadding ? dimen32 : 0,
              horizontal: dimen176,
            );
}
