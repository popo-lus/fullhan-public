// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LegacySettings _$LegacySettingsFromJson(Map<String, dynamic> json) =>
    _LegacySettings(
      koanIcsUrl: json['koanIcsUrl'] as String? ?? '',
      cleIcsUrl: json['cleIcsUrl'] as String? ?? '',
      activated: json['activated'] as bool? ?? false,
      notification: json['notification'] as bool? ?? false,
      koanNotification: json['koanNotification'] as bool? ?? true,
      cleNotificationBefore10Min:
          json['cleNotificationBefore10Min'] as bool? ?? false,
      cleNotificationBefore60Min:
          json['cleNotificationBefore60Min'] as bool? ?? true,
      cleNotificationBefore12Hour:
          json['cleNotificationBefore12Hour'] as bool? ?? true,
      koanTimetableMaxClass:
          (json['koanTimetableMaxClass'] as num?)?.toInt() ?? 6,
      isKoanTimetableShowSaturday:
          json['isKoanTimetableShowSaturday'] as bool? ?? false,
    );

Map<String, dynamic> _$LegacySettingsToJson(_LegacySettings instance) =>
    <String, dynamic>{
      'koanIcsUrl': instance.koanIcsUrl,
      'cleIcsUrl': instance.cleIcsUrl,
      'activated': instance.activated,
      'notification': instance.notification,
      'koanNotification': instance.koanNotification,
      'cleNotificationBefore10Min': instance.cleNotificationBefore10Min,
      'cleNotificationBefore60Min': instance.cleNotificationBefore60Min,
      'cleNotificationBefore12Hour': instance.cleNotificationBefore12Hour,
      'koanTimetableMaxClass': instance.koanTimetableMaxClass,
      'isKoanTimetableShowSaturday': instance.isKoanTimetableShowSaturday,
    };
