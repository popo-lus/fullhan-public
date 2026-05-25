import 'package:auto_route/auto_route.dart';
import 'package:fullhan/router/auto_route_guard.dart';
import 'package:fullhan/screens/assignment/page.dart';
import 'package:fullhan/screens/class/page.dart';
import 'package:fullhan/screens/home/page.dart';
import 'package:fullhan/screens/root_page/root_page.dart';
import 'package:fullhan/screens/settings/page.dart';
import 'package:fullhan/screens/welcome_cle_settings/page.dart';
import 'package:fullhan/screens/welcome_complete/page.dart';
import 'package:fullhan/screens/welcome_koan_settings/page.dart';
import 'package:fullhan/screens/welcome_page/page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';
part 'router.gr.dart';

@Riverpod(keepAlive: true)
AppRouter appRouter(Ref ref) => AppRouter(
      authGuard: ref.watch(authGuardProvider),
    );

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter({required this.authGuard});
  final AuthGuard authGuard;

  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          path: '/',
          initial: true,
          guards: [authGuard],
          page: RootRoute.page,
          children: [
            AutoRoute(
              path: 'home',
              initial: true,
              page: HomeRoute.page,
            ),
            AutoRoute(
              path: 'class',
              page: ClassRoute.page,
            ),
            AutoRoute(
              path: 'assignment',
              page: AssignmentRoute.page,
            ),
          ],
        ),
        AutoRoute(path: '/welcome', page: WelcomeRoute.page),
        AutoRoute(path: '/settings', page: SettingsRoute.page),
        AutoRoute(path: '/welcomekoan', page: WelcomeKoanSettingsRoute.page),
        AutoRoute(path: '/welcomecle', page: WelcomeCleSettingsRoute.page),
        AutoRoute(path: '/welcomecomplete', page: WelcomeCompleteRoute.page),
      ];
}
