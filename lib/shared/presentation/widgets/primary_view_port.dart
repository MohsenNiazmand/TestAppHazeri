import 'package:flutter/cupertino.dart';
import 'package:test_app/core/extensions/device_type_extension.dart';
import 'package:test_app/shared/domain/enums/enums.dart';

class PrimaryViewPort extends StatelessWidget {
  const PrimaryViewPort({
    required this.desktop,
    required this.tablet,
    required this.mobile,
    super.key,
  });

  final Widget desktop;
  final Widget tablet;
  final Widget mobile;

  @override
  Widget build(BuildContext context) {
    final deviceType = context.deviceType;
    return switch (deviceType) {
      DeviceTypeEnum.mobile => mobile,
      DeviceTypeEnum.tablet => tablet,
      DeviceTypeEnum.desktop => desktop,
    };
  }
}
