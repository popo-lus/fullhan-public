import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/screens/components/st_textfield_dialog.dart';
import 'package:fullhan/screens/welcome_cle_settings/children/welcome_cle_settings_first.dart';
import 'package:fullhan/screens/welcome_cle_settings/children/welcome_cle_settings_second.dart';
import 'package:fullhan/utils/result.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:introduction_screen/introduction_screen.dart';

@RoutePage()
class WelcomeCleSettingsPage extends ConsumerWidget {
  const WelcomeCleSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageViewModels = [
      welcomeCleSettingsFirstPage(),
      welcomeCleSettingsSecondPage(context),
    ];

    return Scaffold(
      appBar: AppBar(),
      body: IntroductionScreen(
        pages: pageViewModels,
        onDone: () async => showDialog(
          context: context,
          builder: (context) => StTextfieldDialog(
            topText: '取得したURLを入力してください',
            labelText: 'CLE連携用URL',
            hintText:
                'https://www.cle.osaka-u.ac.jp/webapps/calendar/calendarFeed/~/learn.ics',
            regExp:
                r'^https://www.cle.osaka-u.ac.jp/webapps/calendar/calendarFeed/.*learn\.ics$',
            onSubmitted: (inputText) async {
              final settings =
                  ref.read(settingsRepositoryProvider).getSettings();
              switch (settings) {
                case Ok<Settings>():
                  await ref.read(settingsRepositoryProvider).saveSettings(
                        settings.value.copyWith(cleIcsUrl: inputText),
                      );
                  if (context.mounted) {
                    Navigator.pop(context);
                    await AutoRouter.of(context).pushPath('/welcomecomplete');
                  }
                case Error<Settings>():
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('設定の取得に失敗しました'),
                    ),
                  );
              }
            },
          ),
        ),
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
