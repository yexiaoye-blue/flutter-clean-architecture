import 'package:auto_route/auto_route.dart';
import 'package:flutter_clean_architecture/routing/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const .cupertino();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: TodoRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
  ];

  @override
  List<AutoRouteGuard> get guards => const [];
}
