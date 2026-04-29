import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:test_app/shared/presentation/my_app.dart';

void main() {
  // Use path URL strategy for Flutter web (removes hash from URLs)
  usePathUrlStrategy();
  // Keep imperative navigation APIs in sync with the URL
  GoRouter.optionURLReflectsImperativeAPIs = true;

  runApp(ProviderScope(child: MyApp()));
}
