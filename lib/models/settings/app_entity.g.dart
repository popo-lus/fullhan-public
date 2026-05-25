// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Settings _$SettingsFromJson(Map<String, dynamic> json) => _Settings(
      koanIcsUrl: json['koanIcsUrl'] as String?,
      cleIcsUrl: json['cleIcsUrl'] as String?,
      isActivated: json['isActivated'] as bool? ?? false,
      isNotificationEnabled: json['isNotificationEnabled'] as bool? ?? false,
      isClassNotificationEnabled:
          json['isClassNotificationEnabled'] as bool? ?? true,
      isAssignmentNotificationBefore10MinEnabled:
          json['isAssignmentNotificationBefore10MinEnabled'] as bool? ?? false,
      isAssignmentNotificationBefore60MinEnabled:
          json['isAssignmentNotificationBefore60MinEnabled'] as bool? ?? true,
      isAssignmentNotificationBefore12HourEnabled:
          json['isAssignmentNotificationBefore12HourEnabled'] as bool? ?? true,
      maxClassesInTimetable:
          (json['maxClassesInTimetable'] as num?)?.toInt() ?? 6,
      shouldShowSaturdayInTimetable:
          json['shouldShowSaturdayInTimetable'] as bool? ?? false,
      shouldShowTimeInTimetable:
          json['shouldShowTimeInTimetable'] as bool? ?? false,
    );

Map<String, dynamic> _$SettingsToJson(_Settings instance) => <String, dynamic>{
      'koanIcsUrl': instance.koanIcsUrl,
      'cleIcsUrl': instance.cleIcsUrl,
      'isActivated': instance.isActivated,
      'isNotificationEnabled': instance.isNotificationEnabled,
      'isClassNotificationEnabled': instance.isClassNotificationEnabled,
      'isAssignmentNotificationBefore10MinEnabled':
          instance.isAssignmentNotificationBefore10MinEnabled,
      'isAssignmentNotificationBefore60MinEnabled':
          instance.isAssignmentNotificationBefore60MinEnabled,
      'isAssignmentNotificationBefore12HourEnabled':
          instance.isAssignmentNotificationBefore12HourEnabled,
      'maxClassesInTimetable': instance.maxClassesInTimetable,
      'shouldShowSaturdayInTimetable': instance.shouldShowSaturdayInTimetable,
      'shouldShowTimeInTimetable': instance.shouldShowTimeInTimetable,
    };
