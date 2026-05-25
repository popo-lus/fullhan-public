// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Classes _$ClassesFromJson(Map<String, dynamic> json) => _Classes(
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      items: (json['items'] as List<dynamic>)
          .map((e) => ClassItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ClassesToJson(_Classes instance) => <String, dynamic>{
      'lastUpdated': instance.lastUpdated.toIso8601String(),
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_ClassItem _$ClassItemFromJson(Map<String, dynamic> json) => _ClassItem(
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      summary: json['summary'] as String,
      uid: json['uid'] as String,
      classPeriod: (json['classPeriod'] as num).toInt(),
      classStatus: $enumDecode(_$ClassStatusEnumMap, json['classStatus']),
      location: json['location'] as String?,
    );

Map<String, dynamic> _$ClassItemToJson(_ClassItem instance) =>
    <String, dynamic>{
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'summary': instance.summary,
      'uid': instance.uid,
      'classPeriod': instance.classPeriod,
      'classStatus': _$ClassStatusEnumMap[instance.classStatus]!,
      'location': instance.location,
    };

const _$ClassStatusEnumMap = {
  ClassStatus.none: 'none',
  ClassStatus.classroomChange: 'classroomChange',
  ClassStatus.classCancel: 'classCancel',
};
