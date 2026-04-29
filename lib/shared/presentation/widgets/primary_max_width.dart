import 'package:flutter/cupertino.dart';
import 'package:test_app/core/constants/dimensions.dart';

class PrimaryMaxWidth extends StatelessWidget {
  const PrimaryMaxWidth({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: myAppMaxWidth,
      child: child,
    );
  }
}
