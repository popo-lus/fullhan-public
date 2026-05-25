import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_entity.freezed.dart';
part 'app_entity.g.dart';

@freezed
abstract class Settings with _$Settings {
  const factory Settings({
    String? koanIcsUrl,
    String? cleIcsUrl,
    @Default(false) bool isActivated,
    @Default(false) bool isNotificationEnabled,
    @Default(true) bool isClassNotificationEnabled,
    @Default(false) bool isAssignmentNotificationBefore10MinEnabled,
    @Default(true) bool isAssignmentNotificationBefore60MinEnabled,
    @Default(true) bool isAssignmentNotificationBefore12HourEnabled,
    @Default(6) int maxClassesInTimetable,
    @Default(false) bool shouldShowSaturdayInTimetable,
    @Default(false) bool shouldShowTimeInTimetable,
  }) = _Settings;

  factory Settings.fromJson(Map<String, dynamic> json) =>
      _$SettingsFromJson(json);
}
