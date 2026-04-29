import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/core/constants/dimensions.dart';

class PrimaryButton extends HookConsumerWidget {
  const PrimaryButton({
    required this.onTap,
    required this.text,
    required this.textStyle,
    required this.backgroundColor,
    required this.foregroundColor,
    this.height,
    super.key,
  });

  final VoidCallback onTap;
  final String text;
  final TextStyle textStyle;
  final Color backgroundColor;
  final Color foregroundColor;
  final double? height;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor,
        minimumSize:  Size(0,height ?? dimen64),
        padding: const EdgeInsets.symmetric(horizontal: dimen40),
        side: BorderSide(color: foregroundColor, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(dimen56),
        ),
        foregroundColor: foregroundColor,
      ),
      child: Text(text, style: textStyle),
    );
  }
}
