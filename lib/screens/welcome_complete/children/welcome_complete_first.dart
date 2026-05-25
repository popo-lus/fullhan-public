import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fullhan/features/notification/feature.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/utils/result.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:introduction_screen/introduction_screen.dart';

PageViewModel welcomeCompleteFirstPage(BuildContext context, WidgetRef ref) {
  final isEnableNotificationState = useState(false);

  return PageViewModel(
    title: '通知機能',
    bodyWidget: Column(
      children: [
        const Text('授業の開始前や課題の締め切り前に'),
        const Text('通知を受け取ることができます'),
        const SizedBox(height: 16),
        const Text('初期設定では、以下の時間に通知が届きます'),
        const Text('授業開始の10分前'),
        const Text('課題の締め切りの1時間、12時間前'),
        const SizedBox(height: 32),
        if (isEnableNotificationState.value)
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle_outline_rounded),
              SizedBox(width: 4),
              Text('通知機能が有効になりました'),
            ],
          ),
        if (!isEnableNotificationState.value)
          const Text('通知を受け取るには以下のボタンを押してください'),
      ],
    ),
    image: Image.asset(
      'assets/images/introduction/notification.png',
    ),
    footer: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
        ),
        child: Text(
          '通知機能を有効にする',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        onPressed: () async {
          final isEnableNotification = await ref
              .read(notificationFeatureProvider)
              .notificationService
              .requestPermissions();
          if (isEnableNotification) {
            final settings = ref.read(settingsRepositoryProvider).getSettings();
            if (settings is Ok<Settings> && context.mounted) {
              await ref.read(settingsRepositoryProvider).saveSettings(
                    settings.value.copyWith(isNotificationEnabled: true),
                  );
              isEnableNotificationState.value = true;
            } else if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('設定の取得に失敗しました'),
                ),
              );
            }
          }
        },
      ),
    ),
    decoration: const PageDecoration(
      bodyFlex: 6,
      imageFlex: 6,
      safeArea: 80,
    ),
  );
}
