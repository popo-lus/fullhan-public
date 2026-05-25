import 'package:auto_route/auto_route.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/router/router.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auto_route_guard.g.dart';

@Riverpod(keepAlive: true)
AuthGuard authGuard(Ref ref) =>
    AuthGuard(() => ref.read(settingsRepositoryProvider).getSettings());

class AuthGuard extends AutoRouteGuard {
  AuthGuard(this.getSettings);
  final Result<Settings> Function() getSettings;

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    final settings = getSettings();

    switch (settings) {
      case Ok<Settings>():
        if (settings.value.isActivated) {
          // 設定済みの場合はページ遷移を許可
          resolver.next();
        } else {
          // 未設定の場合はWelcomePageにリダイレクト
          await resolver.redirectUntil(const WelcomeRoute());
        }
      case Error<Settings>():
        // 設定の取得に失敗した場合もWelcomePageにリダイレクト
        await resolver.redirectUntil(const WelcomeRoute());
    }
  }
}
