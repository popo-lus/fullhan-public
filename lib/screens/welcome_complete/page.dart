import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/router/router.dart';
import 'package:fullhan/screens/welcome_complete/children/welcome_complete_first.dart';
import 'package:fullhan/screens/welcome_complete/children/welcome_complete_second.dart';
import 'package:fullhan/utils/result.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:introduction_screen/introduction_screen.dart';

@RoutePage()
class WelcomeCompletePage extends HookConsumerWidget {
  const WelcomeCompletePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageViewModels = [
      welcomeCompleteFirstPage(context, ref),
      welcomeCompleteSecondPage(context),
    ];

    return Scaffold(
      appBar: AppBar(),
      body: IntroductionScreen(
        pages: pageViewModels,
        onDone: () async {
          final settings = ref.read(settingsRepositoryProvider).getSettings();
          switch (settings) {
            case Ok<Settings>():
              await ref.read(settingsRepositoryProvider).saveSettings(
                    settings.value.copyWith(isActivated: true),
                  );
              if (context.mounted) {
                await AutoRouter.of(context).replaceAll([const HomeRoute()]);
              }
            case Error<Settings>():
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('設定の取得に失敗しました'),
                ),
              );
          }
        },
        next: const Text('次へ'),
        done: const Text('完了'),
        dotsDecorator: DotsDecorator(
          activeColor: Theme.of(context).colorScheme.primary,
          size: const Size.square(10),
          activeSize: const Size(20, 10),
          spacing: const EdgeInsets.symmetric(horizontal: 3),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
    );
  }
}
