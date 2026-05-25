import 'package:flutter/material.dart';
import 'package:fullhan/features/notification/feature.dart';
import 'package:fullhan/features/watch_os_connectivity/feature.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/providers/shared_prefs/provider.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/screens/components/secondary_appbar.dart';
import 'package:fullhan/screens/components/st_textfield_dialog.dart';
import 'package:fullhan/utils/result.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class DevPage extends ConsumerWidget {
  const DevPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
        appBar: const SecondaryAppbar(
          title: 'Notification Test',
        ),
        body: Column(
          children: [
            const Text('Notification Test'),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(notificationFeatureProvider)
                    .notificationService
                    .requestPermissions();
              },
              child: const Text('request permission'),
            ),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(notificationFeatureProvider)
                    .notificationService
                    .showNotification(
                      id: 0,
                      title: 'title',
                      body: 'test',
                    );
              },
              child: const Text('Show Notification'),
            ),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(notificationFeatureProvider)
                    .notificationService
                    .scheduleNotification(
                      id: 0,
                      title: 'title',
                      body: 'body',
                      scheduledDate:
                          DateTime.now().add(const Duration(seconds: 5)),
                    );
              },
              child: const Text('schedule Notification'),
            ),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(notificationFeatureProvider)
                    .notificationService
                    .cancelAllNotifications();
              },
              child: const Text('cancel Notification'),
            ),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(notificationFeatureProvider)
                    .notificationService
                    .cancelFutureNotifications();
              },
              child: const Text('cancel Future Notification'),
            ),
            const Text('change settings'),
            ElevatedButton(
              onPressed: () async {
                await showDialog(
                  context: context,
                  builder: (context) => StTextfieldDialog(
                    topText: 'KOAN URL',
                    labelText: 'KOAN URL',
                    hintText:
                        'https://g-calendar.koan.osaka-u.ac.jp/calendar/~.ics',
                    regExp: '',
                    onSubmitted: (inputText) async {
                      final settings =
                          ref.read(settingsRepositoryProvider).getSettings();
                      switch (settings) {
                        case Ok<Settings>():
                          final newSettings = settings.value.copyWith(
                            koanIcsUrl: inputText,
                          );
                          await ref
                              .read(settingsRepositoryProvider)
                              .saveSettings(newSettings);
                        case Error<Settings>():
                          // エラー時の処理
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Failed to load settings'),
                            ),
                          );
                      }
                      // ignore: use_build_context_synchronously
                      Navigator.pop(context); // dialog閉じる
                    },
                  ),
                );
              },
              child: const Text('change koan cal url'),
            ),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(sharedPreferencesProvider)
                    .remove('koan_calendar_cache');
                await ref
                    .read(sharedPreferencesProvider)
                    .remove('cle_calendar_cache');
              },
              child: const Text('reset cal cache'),
            ),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(settingsRepositoryProvider)
                    .saveSettings(const Settings());
                await ref
                    .read(sharedPreferencesProvider)
                    .remove('koan_calendar_cache');
                await ref
                    .read(sharedPreferencesProvider)
                    .remove('cle_calendar_cache');
              },
              child: const Text('reset app'),
            ),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(watchOsConnectivityFeatureProvider)
                    .sendDataToWatchOs();
              },
              child: const Text('Send Data to WatchOS'),
            ),
          ],
        ),
      );
}
