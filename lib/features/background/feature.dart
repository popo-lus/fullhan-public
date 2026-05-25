import 'dart:developer';
import 'dart:io';
import 'package:background_fetch/background_fetch.dart';
import 'package:fullhan/features/notification/feature.dart';
import 'package:fullhan/features/watch_os_connectivity/feature.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

// ignore: unreachable_from_main
Future<void> initPlatformState() async {
  // Configure BackgroundFetch.
  final int status = await BackgroundFetch.configure(
      BackgroundFetchConfig(
        minimumFetchInterval: 15,
        stopOnTerminate: false,
        enableHeadless: true,
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresStorageNotLow: false,
        requiresDeviceIdle: false,
        requiredNetworkType: NetworkType.ANY,
      ), (taskId) async {
    // ここにバックグラウンドで実行したい処理を書く
    log('[BackgroundFetch] Event received $taskId');
    final ProviderContainer ref = ProviderContainer();

    try {
      final NotificationFeature notificationFeature =
          notificationFeatureProviderWithoutRef(ref);
      await notificationFeature.setNotification();

      if (Platform.isIOS) {
        final WatchOsConnectivityFeature watchOsConnectivityFeature =
            watchOsConnectivityFeatureProviderWithoutRef(ref);
        await watchOsConnectivityFeature.sendDataToWatchOs();
      }
    } on Exception catch (error) {
      log('[BackgroundFetch] エラーが発生しました: $error');
    } finally {
      ref.dispose();
      // OSに処理完了を通知
      await BackgroundFetch.finish(taskId);
    }
  }, (taskId) async {
    // バックグラウンドでの処理がタイムアウトした場合
    // This task has exceeded its allowed running-time.  You must stop what you're doing and immediately .finish(taskId)
    log('[BackgroundFetch] TASK TIMEOUT taskId: $taskId');
    await BackgroundFetch.finish(taskId);
  });
  log('[BackgroundFetch] configure success: $status');
}

// [Android-only] This "Headless Task" is run when the Android app is terminated with `enableHeadless: true`
// Be sure to annotate your callback function to avoid issues in release mode on Flutter >= 3.3.0
@pragma('vm:entry-point')
Future<void> backgroundFetchHeadlessTask(HeadlessTask task) async {
  final String taskId = task.taskId;
  final bool isTimeout = task.timeout;
  if (isTimeout) {
    // This task has exceeded its allowed running-time.
    // You must stop what you're doing and immediately .finish(taskId)
    log('[BackgroundFetch] Headless task timed-out: $taskId');
    await BackgroundFetch.finish(taskId);
    return;
  }
  log('[BackgroundFetch] Headless event received.');
  // Do your work here...
  final ProviderContainer ref = ProviderContainer();

  try {
    final NotificationFeature notificationFeature =
        notificationFeatureProviderWithoutRef(ref);
    await notificationFeature.setNotification();

    if (Platform.isIOS) {
      final WatchOsConnectivityFeature watchOsConnectivityFeature =
          watchOsConnectivityFeatureProviderWithoutRef(ref);
      await watchOsConnectivityFeature.sendDataToWatchOs();
    }
  } on Exception catch (error) {
    log('[BackgroundFetch] Headlessタスクでエラーが発生しました: $error');
  } finally {
    ref.dispose();
    await BackgroundFetch.finish(taskId);
  }
}
