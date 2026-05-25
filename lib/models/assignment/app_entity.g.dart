// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Assignments _$AssignmentsFromJson(Map<String, dynamic> json) => _Assignments(
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      items: (json['items'] as List<dynamic>)
          .map((e) => AssignmentItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AssignmentsToJson(_Assignments instance) =>
    <String, dynamic>{
      'lastUpdated': instance.lastUpdated.toIso8601String(),
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_AssignmentItem _$AssignmentItemFromJson(Map<String, dynamic> json) =>
    _AssignmentItem(
      date: DateTime.parse(json['date'] as String),
      summary: json['summary'] as String,
      uid: json['uid'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$AssignmentItemToJson(_AssignmentItem instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'summary': instance.summary,
      'uid': instance.uid,
      'description': instance.description,
    };
