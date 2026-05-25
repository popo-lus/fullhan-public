import 'package:freezed_annotation/freezed_annotation.dart';

part 'entity.freezed.dart';
part 'entity.g.dart';

@freezed
abstract class LegacySettings with _$LegacySettings {
  const factory LegacySettings({
    @Default('') String koanIcsUrl,
    @Default('') String cleIcsUrl,
    @Default(false) bool activated,
    @Default(false) bool notification,
    @Default(true) bool koanNotification,
    @Default(false) bool cleNotificationBefore10Min,
    @Default(true) bool cleNotificationBefore60Min,
    @Default(true) bool cleNotificationBefore12Hour,
    @Default(6) int koanTimetableMaxClass,
    @Default(false) bool isKoanTimetableShowSaturday,
  }) = _LegacySettings;

  factory LegacySettings.fromJson(Map<String, dynamic> json) =>
      _$LegacySettingsFromJson(json);
}
