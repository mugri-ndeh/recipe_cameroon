import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'routes.gr.dart';

@Singleton()
@AutoRouterConfig(replaceInRouteName: 'Page|Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
  ];
}
