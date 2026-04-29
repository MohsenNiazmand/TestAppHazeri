import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:test_app/config/routes/routes.dart';
import 'package:test_app/config/routes/transitions.dart';
import 'package:test_app/config/theme/app_styles.dart';
import 'package:test_app/features/home/presentation/home_screen.dart';

final GlobalKey<NavigatorState> rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

class AppRouter {
  late final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.home,
    errorPageBuilder: (context, state) => MaterialPage<void>(
      key: state.pageKey,
      child: Center(
        child: Text(
          'Some Navigation error happened!!!',
          style: AppStyles().styleText_32_700(),
        ),
      ),
    ),
    routes: [
      _route(
        path: Routes.home,
        pageBuilder: (state) => const HomeScreen(),
      ),

    ],
  );

  void popValue(BuildContext context, int value) {
    int v = 0;
    while (v < value) {
      GoRouter.of(context).pop();
      v++;
    }
  }

  GoRoute _route({
    required String path,
    required Widget Function(GoRouterState state) pageBuilder,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
    List<GoRoute> routes = const [],
  }) =>
      GoRoute(
        path: path,
        routes: routes,
        pageBuilder: (BuildContext context, GoRouterState state) =>
            CustomTransitionPage<void>(
          key: state.pageKey,
          restorationId: state.pageKey.value,
          child: pageBuilder(state),
          transitionsBuilder: transition ?? fadeTransition,
        ),
      );
}
