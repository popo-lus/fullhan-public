import 'package:auto_route/auto_route.dart';
import 'package:background_fetch/background_fetch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fullhan/features/background/feature.dart';
import 'package:fullhan/features/notification/feature.dart';
import 'package:fullhan/screens/components/secondary_appbar.dart';
import 'package:fullhan/screens/components/st_textfield_dialog.dart';
import 'package:fullhan/screens/settings/components/st_category_text.dart';
import 'package:fullhan/screens/settings/components/st_listtile.dart';
import 'package:fullhan/screens/settings/components/st_listtile_with_dropdown.dart';
import 'package:fullhan/screens/settings/components/st_switch_listtile.dart';
import 'package:fullhan/screens/settings/view_model.dart';
import 'package:fullhan/utils/svg_color_mapper.dart';
import 'package:fullhan/utils/url_collection.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class SettingsPage extends ConsumerWidget {
  const SettingsPage({
    super.key,
  });

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(settingsPageVMProvider);

    return Scaffold(
      appBar: const SecondaryAppbar(title: '設定'),
      body: ListView(
        children: [
          const StCategoryText(text: '通知'),
          StSwitchListtile(
            mainText: '通知',
            subText: 'アプリ全体の通知をON/OFFします',
            maxLines: 2,
            icon: const Icon(Icons.notifications_outlined),
            value: state.settings.isNotificationEnabled,
            onChanged: (value) async {
              await ref.read(settingsPageVMProvider.notifier).updateSettings(
                    state.settings.copyWith(isNotificationEnabled: value),
                  );

              if (value) {
                await initPlatformState();
                await BackgroundFetch.registerHeadlessTask(
                  backgroundFetchHeadlessTask,
                );

                final FlutterLocalNotificationsPlugin
                    flutterLocalNotificationsPlugin =
                    FlutterLocalNotificationsPlugin();

                await flutterLocalNotificationsPlugin.initialize(
                  const InitializationSettings(
                    android: AndroidInitializationSettings('ic_stat'),
                    iOS: DarwinInitializationSettings(),
                    macOS: DarwinInitializationSettings(),
                  ),
                );

                try {
                  await ref.read(notificationFeatureProvider).setNotification();
                } on Exception catch (_) {
                  if (context.mounted) {
                    _exceptionSnackBar(context);
                  }
                }
              } else {
                await ref
                    .read(notificationFeatureProvider)
                    .cancelAllNotifications();
              }
            },
          ),
          StSwitchListtile(
            mainText: '授業通知',
            subText: '授業10分前に通知します',
            maxLines: 2,
            icon: const Icon(Icons.notifications_outlined),
            value: state.settings.isNotificationEnabled &&
                state.settings.isClassNotificationEnabled,
            onChanged: (value) async {
              await ref.read(settingsPageVMProvider.notifier).updateSettings(
                    state.settings.copyWith(isClassNotificationEnabled: value),
                  );
              try {
                await ref.read(notificationFeatureProvider).setNotification();
              } on Exception catch (_) {
                if (context.mounted) {
                  _exceptionSnackBar(context);
                }
              }
            },
          ),
          StSwitchListtile(
            mainText: '課題通知（10分前）',
            subText: '課題締め切りの10分前に通知します',
            maxLines: 2,
            icon: const Icon(Icons.notifications_outlined),
            value: state.settings.isNotificationEnabled &&
                state.settings.isAssignmentNotificationBefore10MinEnabled,
            onChanged: (value) async {
              await ref.read(settingsPageVMProvider.notifier).updateSettings(
                    state.settings.copyWith(
                      isAssignmentNotificationBefore10MinEnabled: value,
                    ),
                  );
              try {
                await ref.read(notificationFeatureProvider).setNotification();
              } on Exception catch (_) {
                if (context.mounted) {
                  _exceptionSnackBar(context);
                }
              }
            },
          ),
          StSwitchListtile(
            mainText: '課題通知（1時間前）',
            subText: '課題締め切りの1時間前に通知します',
            maxLines: 2,
            icon: const Icon(Icons.notifications_outlined),
            value: state.settings.isNotificationEnabled &&
                state.settings.isAssignmentNotificationBefore60MinEnabled,
            onChanged: (value) async {
              await ref.read(settingsPageVMProvider.notifier).updateSettings(
                    state.settings.copyWith(
                      isAssignmentNotificationBefore60MinEnabled: value,
                    ),
                  );
              try {
                await ref.read(notificationFeatureProvider).setNotification();
              } on Exception catch (_) {
                if (context.mounted) {
                  _exceptionSnackBar(context);
                }
              }
            },
          ),
          StSwitchListtile(
            mainText: '課題通知（12時間前）',
            subText: '課題締め切りの12時間前に通知します',
            maxLines: 2,
            icon: const Icon(Icons.notifications_outlined),
            value: state.settings.isNotificationEnabled &&
                state.settings.isAssignmentNotificationBefore12HourEnabled,
            onChanged: (value) async {
              await ref.read(settingsPageVMProvider.notifier).updateSettings(
                    state.settings.copyWith(
                      isAssignmentNotificationBefore12HourEnabled: value,
                    ),
                  );
              try {
                await ref.read(notificationFeatureProvider).setNotification();
              } on Exception catch (_) {
                if (context.mounted) {
                  _exceptionSnackBar(context);
                }
              }
            },
          ),
          const StCategoryText(text: '時間割'),
          StSwitchListtile(
            mainText: '土曜日表示（週ごと）',
            subText: '時間割(週ごと)に土曜日の授業を表示します',
            maxLines: 2,
            icon: const Icon(Icons.calendar_today_outlined),
            value: state.settings.shouldShowSaturdayInTimetable,
            onChanged: (value) async {
              await ref.read(settingsPageVMProvider.notifier).updateSettings(
                    state.settings.copyWith(
                      shouldShowSaturdayInTimetable: value,
                    ),
                  );
              await ref.read(settingsPageVMProvider.notifier).refreshClasses();
            },
          ),
          StListtileWithDropdown(
            mainText: '表示時限（週ごと）',
            subText: '時間割(週ごと)に何時間目まで表示するかを選択します',
            maxLines: 2,
            icon: const Icon(Icons.calendar_today_outlined),
            dropdownMenuEntries: const [
              DropdownMenuEntry<String>(label: '5', value: '5'),
              DropdownMenuEntry<String>(label: '6', value: '6'),
              DropdownMenuEntry<String>(label: '7', value: '7'),
            ],
            initialSelection: state.settings.maxClassesInTimetable.toString(),
            onSelected: (value) async {
              if (value != null) {
                await ref.read(settingsPageVMProvider.notifier).updateSettings(
                      state.settings.copyWith(
                        maxClassesInTimetable: int.parse(value),
                      ),
                    );
                await ref
                    .read(settingsPageVMProvider.notifier)
                    .refreshClasses();
              }
            },
          ),
          StSwitchListtile(
            mainText: '時間表示（週ごと）',
            subText: '時間割(週ごと)に授業開始/終了時間を表示します',
            maxLines: 2,
            icon: const Icon(Icons.calendar_today_outlined),
            value: state.settings.shouldShowTimeInTimetable,
            onChanged: (value) async {
              await ref.read(settingsPageVMProvider.notifier).updateSettings(
                    state.settings.copyWith(
                      shouldShowTimeInTimetable: value,
                    ),
                  );
              await ref.read(settingsPageVMProvider.notifier).refreshClasses();
            },
          ),
          const StCategoryText(text: 'URL'),
          StListtile(
            mainText: 'KOAN 連携URL',
            subText: (state.settings.koanIcsUrl != '')
                ? state.settings.koanIcsUrl
                : '未設定',
            icon: const Icon(Icons.link_outlined),
            onTap: () async => showDialog(
              context: context,
              builder: (context) => StTextfieldDialog(
                topText: 'KOAN 連携URL',
                labelText: 'KOAN URL',
                hintText:
                    'https://g-calendar.koan.osaka-u.ac.jp/calendar/~.ics',
                regExp:
                    r'^https://g-calendar.koan.osaka-u.ac.jp/calendar/.*\.ics$',
                initialValue: state.settings.koanIcsUrl,
                onSubmitted: (inputText) async {
                  await ref
                      .read(settingsPageVMProvider.notifier)
                      .updateSettings(
                        state.settings.copyWith(koanIcsUrl: inputText),
                      );
                  await ref
                      .read(settingsPageVMProvider.notifier)
                      .refreshClasses();
                  if (context.mounted) {
                    Navigator.pop(context); // dialog閉じる
                  }
                },
              ),
            ),
          ),
          StListtile(
            mainText: 'CLE 連携URL',
            subText: (state.settings.cleIcsUrl != '')
                ? state.settings.cleIcsUrl
                : '未設定',
            icon: const Icon(Icons.link_outlined),
            onTap: () async => showDialog(
              context: context,
              builder: (context) => StTextfieldDialog(
                topText: 'CLE 連携URL',
                labelText: 'CLE URL',
                hintText:
                    'https://www.cle.osaka-u.ac.jp/webapps/calendar/calendarFeed/~/learn.ics',
                regExp:
                    r'^https://www.cle.osaka-u.ac.jp/webapps/calendar/calendarFeed/.*learn\.ics$',
                initialValue: state.settings.cleIcsUrl,
                onSubmitted: (inputText) async {
                  await ref
                      .read(settingsPageVMProvider.notifier)
                      .updateSettings(
                        state.settings.copyWith(cleIcsUrl: inputText),
                      );
                  await ref
                      .read(settingsPageVMProvider.notifier)
                      .refreshAssignments();
                  if (context.mounted) {
                    Navigator.pop(context); // dialog閉じる
                  }
                },
              ),
            ),
          ),
          const StCategoryText(text: 'その他'),
          StListtile(
            mainText: 'このアプリについて',
            icon: const Icon(Icons.info_outline),
            onTap: () async {
              final packageInfo = await PackageInfo.fromPlatform();
              showAboutDialog(
                // ignore: use_build_context_synchronously
                context: context,
                applicationName: packageInfo.appName,
                applicationVersion: packageInfo.version,
                applicationIcon: SvgPicture(
                  SvgAssetLoader(
                    'assets/images/FullHan_icon_v01.svg',
                    colorMapper: SvgColorMapper(
                      fromcolor: const Color(0xff364c97),
                      // ignore: use_build_context_synchronously
                      toColor: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  width: 44,
                  height: 44,
                ),
                children: [
                  const Text('©︎2025 ぽぽらす'),
                  const Text('Supported by ぽちぽちのつどい'),
                ],
              );
            },
          ),
          StListtile(
            mainText: 'フィードバックを送信',
            subText: 'アプリに関する質問・要望、バグ報告等',
            maxLines: 2,
            icon: const Icon(Icons.feedback_outlined),
            onTap: () async => _launchUrl(
              Uri.parse(UrlCollection.feedbackSendUrl),
            ),
          ),
          StListtile(
            mainText: '開発者X(旧Twitter)',
            subText: '@popo_lus',
            icon: const Icon(Icons.language_outlined),
            onTap: () async => _launchUrl(
              Uri.parse(UrlCollection.developerXUrl),
            ),
          ),
          StListtile(
            mainText: '利用規約',
            icon: const Icon(Icons.article_outlined),
            onTap: () async => _launchUrl(
              Uri.parse(UrlCollection.termsOfServiceUrl),
            ),
          ),
          StListtile(
            mainText: 'プライバシーポリシー',
            icon: const Icon(Icons.privacy_tip_outlined),
            onTap: () async => _launchUrl(
              Uri.parse(UrlCollection.privacyPolicyUrl),
            ),
          ),
        ],
      ),
    );
  }

  void _exceptionSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('通知の設定に失敗しました。'),
      ),
    );
  }
}
