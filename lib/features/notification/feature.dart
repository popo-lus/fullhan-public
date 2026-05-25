import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fullhan/models/assignment/app_entity.dart';
import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/services/local_notifications/service.dart';
import 'package:fullhan/use_cases/assignment/use_case.dart';
import 'package:fullhan/use_cases/class/use_case.dart';
import 'package:fullhan/utils/date_formatter.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'feature.g.dart';

@riverpod
NotificationFeature notificationFeature(Ref ref) => NotificationFeature(
      classUseCase: ref.watch(classUseCaseProvider),
      assignmentUseCase: ref.watch(assignmentUseCaseProvider),
      settingsRepository: ref.watch(settingsRepositoryProvider),
      notificationService: LocalNotificationsService(
        flutterLocalNotificationsPlugin: FlutterLocalNotificationsPlugin(),
      ),
    );

NotificationFeature notificationFeatureProviderWithoutRef(
  ProviderContainer ref,
) =>
    NotificationFeature(
      classUseCase: ref.read(classUseCaseProvider),
      assignmentUseCase: ref.read(assignmentUseCaseProvider),
      settingsRepository: ref.read(settingsRepositoryProvider),
      notificationService: LocalNotificationsService(
        flutterLocalNotificationsPlugin: FlutterLocalNotificationsPlugin(),
      ),
    );

class NotificationFeature {
  NotificationFeature({
    required this.classUseCase,
    required this.assignmentUseCase,
    required this.settingsRepository,
    required this.notificationService,
  });
  final ClassUseCase classUseCase;
  final AssignmentUseCase assignmentUseCase;
  final SettingsRepository settingsRepository;
  final LocalNotificationsService notificationService;

  final Uuid _uuid = const Uuid();

  Future<void> setNotification() async {
    await notificationService.cancelFutureNotifications();

    final settings = settingsRepository.getSettings();

    switch (settings) {
      case Ok<Settings>():
        final koanIcsUrl = settings.value.koanIcsUrl;
        if (koanIcsUrl == null || koanIcsUrl.isEmpty) {
          throw Exception('koan ICS URL is not set');
        }
        final cleIcsUrl = settings.value.cleIcsUrl;
        if (cleIcsUrl == null || cleIcsUrl.isEmpty) {
          throw Exception('cle ICS URL is not set');
        }

        if (settings.value.isNotificationEnabled &&
            settings.value.isClassNotificationEnabled) {
          await _setClassNotifications(
            koanIcsUrl,
            const Duration(minutes: 10),
          );
        }
        if (settings.value.isNotificationEnabled &&
            settings.value.isAssignmentNotificationBefore10MinEnabled) {
          await _setAssignmentNotifications(
            cleIcsUrl,
            const Duration(minutes: 10),
          );
        }
        if (settings.value.isNotificationEnabled &&
            settings.value.isAssignmentNotificationBefore60MinEnabled) {
          await _setAssignmentNotifications(
            cleIcsUrl,
            const Duration(hours: 1),
          );
        }
        if (settings.value.isNotificationEnabled &&
            settings.value.isAssignmentNotificationBefore12HourEnabled) {
          await _setAssignmentNotifications(
            cleIcsUrl,
            const Duration(hours: 12),
          );
        }

      case Error<Settings>():
        throw settings.error;
    }
  }

  Future<bool> requestPermissions() async {
    final bool isGranted = await notificationService.requestPermissions();
    if (isGranted) {
      await setNotification();
    }
    return isGranted;
  }

  Future<void> cancelAllNotifications() async {
    await notificationService.cancelAllNotifications();
  }

  Future<void> cancelFutureNotifications() async {
    await notificationService.cancelFutureNotifications();
  }

  Future<void> _setClassNotifications(
    String koanIcsUrl,
    Duration duration,
  ) async {
    final classData = await classUseCase.getClassesTwoDaysFromNow(
      koanIcsUrl,
      DateTime.now(),
    );
    switch (classData) {
      case Ok<Classes>():
        for (final classItem in classData.value.items) {
          final String startDateString =
              DateFormatter.hHmm(classItem.startDate);
          final String endDateString = DateFormatter.hHmm(classItem.endDate);
          if (classItem.startDate.subtract(duration).isAfter(DateTime.now())) {
            await notificationService.scheduleNotification(
              id: _uuid.v4().hashCode,
              title: '【授業】${classItem.summary}',
              body:
                  '${classItem.classPeriod}限: $startDateString~$endDateString\n場所: ${classItem.location}',
              scheduledDate: classItem.startDate.subtract(duration),
            );
          }
        }

      case Error<Classes>():
        throw classData.error;
    }
  }

  Future<void> _setAssignmentNotifications(
    String cleIcsUrl,
    Duration duration,
  ) async {
    final assignmentData = await assignmentUseCase.getAssignmentsTwoDaysFromNow(
      cleIcsUrl,
      DateTime.now(),
    );
    switch (assignmentData) {
      case Ok<Assignments>():
        for (final assignmentItem in assignmentData.value.items) {
          if (assignmentItem.date.subtract(duration).isAfter(DateTime.now())) {
            await notificationService.scheduleNotification(
              id: _uuid.v4().hashCode,
              title: '【課題】${assignmentItem.summary}',
              body: '提出期限: ${DateFormatter.mMddHHmmss(assignmentItem.date)}',
              scheduledDate: assignmentItem.date.subtract(duration),
            );
          }
        }

      case Error<Assignments>():
        throw assignmentData.error;
    }
  }
}
