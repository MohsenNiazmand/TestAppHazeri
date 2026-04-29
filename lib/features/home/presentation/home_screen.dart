import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/core/extensions/device_type_extension.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deviceType = context.deviceType;

    useEffect(() {
      SchedulerBinding.instance.addPostFrameCallback((_) async {

      });
      return null;
    }, []);



    return const SizedBox();
  }
}
