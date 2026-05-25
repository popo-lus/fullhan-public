import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class LocalNotificationsService {
  LocalNotificationsService({
    required FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin,
  }) : _flutterLocalNotificationsPlugin = flutterLocalNotificationsPlugin;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;

  Future<bool> requestPermissions() async {
    if (Platform.isIOS) {
      final isEnableNotification = await _flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                  IOSFlutterLocalNotificationsPlugin>()
              ?.requestPermissions(
                alert: true,
                badge: true,
                sound: true,
              ) ??
          false;
      return isEnableNotification;
    } else if (Platform.isAndroid) {
      // Android 13 (API レベル 33) 以降で必要
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
          _flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin>();
      final isEnabledNotification =
          await androidImplementation?.requestNotificationsPermission() ??
              false;

      return isEnabledNotification;
    } else {
      return false;
    }
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      'fullhan',
      'フル阪 (FullHan)',
      channelDescription: '授業・課題通知を行います',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );
    const NotificationDetails notificationDetails =
        NotificationDetails(android: androidNotificationDetails);
    await _flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails,
      payload: 'item x',
    );
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    const AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      'fullhan',
      'フル阪 (FullHan)',
      channelDescription: '授業・課題通知を行います',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );
    await _flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      const NotificationDetails(android: androidNotificationDetails),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  Future<void> cancelAllNotifications() async {
    await _flutterLocalNotificationsPlugin.cancelAll();
  }

  Future<void> cancelFutureNotifications() async {
    // TODO: この実装で問題ないかどうかを確認
    await _flutterLocalNotificationsPlugin.cancelAllPendingNotifications();
    /*
    final List<PendingNotificationRequest> pendingNotificationRequests =
        await flutterLocalNotificationsPlugin.pendingNotificationRequests();
    for (final request in pendingNotificationRequests) {
      await flutterLocalNotificationsPlugin.cancel(request.id);
    }
    */
  }
}
