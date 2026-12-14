import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '/core/constants/global.dart';
import '/config/navigation/checker_navigator_observer.dart';
import '/features/auth/login/login_initial_params.dart';
import '/features/auth/login/login_page.dart';
import '/features/bottom_nav/bottom_nav_initial_params.dart';
import '/features/bottom_nav/bottom_nav_page.dart';
import '/features/splash/splash_initial_params.dart';
import '/features/splash/splash_page.dart';
import '/features/{{folder_name}}/{{initial_params_file_name}}';
import '/features/{{folder_name}}/{{page_file_name}}';
import '/injection_container.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: GlobalConstants.navigatorKey,
    initialLocation: AppRoutes.splash,
    observers: <NavigatorObserver>[CheckerNavigatorObserver()],
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.splash,
        builder: (BuildContext context, GoRouterState state) => _StableRouteHost(
          key: state.pageKey,
          createPage: () => SplashPage(
            cubit: getIt(param1: state.extra as SplashInitialParams? ?? const SplashInitialParams()),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (BuildContext context, GoRouterState state) => _StableRouteHost(
          key: state.pageKey,
          createPage: () => LoginPage(cubit: getIt(param1: state.extra! as LoginInitialParams)),
        ),
      ),
      GoRoute(
        path: AppRoutes.bottomNav,
        builder: (BuildContext context, GoRouterState state) => _StableRouteHost(
          key: state.pageKey,
          createPage: () => BottomNavPage(cubit: getIt(param1: state.extra! as BottomNavInitialParams)),
        ),
      ),
      GoRoute(
        path: AppRoutes.{{folder_name_camelCase}},
        builder: (BuildContext context, GoRouterState state) => _StableRouteHost(
          key: state.pageKey,
          createPage: () => {{class_name}}Page(
            cubit: getIt(param1: state.extra! as {{class_name}}InitialParams),
          ),
        ),
      ),
    ],
  );
}

class _StableRouteHost extends StatefulWidget {
  const _StableRouteHost({super.key, required this.createPage});

  final Widget Function() createPage;

  @override
  State<_StableRouteHost> createState() => _StableRouteHostState();
}

class _StableRouteHostState extends State<_StableRouteHost> {
  late final Widget _page;

  @override
  void initState() {
    super.initState();
    _page = widget.createPage();
  }

  @override
  Widget build(BuildContext context) => _page;
}
