import 'package:flutter/material.dart';
import 'package:test_app/shared/domain/enums/enums.dart';

class PrimaryAnimatedSwitcher extends StatelessWidget {

  const PrimaryAnimatedSwitcher(
      {required this.stateCheckerEnum, super.key,
      this.child,
      this.loading,
      this.failed,
      this.initial,
      this.duration,
      });
  final StateCheckerEnum? stateCheckerEnum;
  final Widget? child;
  final Widget? loading;
  final Widget? failed;
  final Widget? initial;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    return Container(
      child:
      (stateCheckerEnum == StateCheckerEnum.loading)
          ? loading
          : (stateCheckerEnum == StateCheckerEnum.failed)
              ? failed
              : (stateCheckerEnum == StateCheckerEnum.done)
                  ? child
                  : initial ?? loading,
    );
  }
}
