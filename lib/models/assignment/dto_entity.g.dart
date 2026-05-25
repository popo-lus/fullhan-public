// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dto_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CleCalendarDto _$CleCalendarDtoFromJson(Map<String, dynamic> json) =>
    _CleCalendarDto(
      version: json['version'] as String,
      prodid: json['prodid'] as String,
      calscale: json['calscale'] as String,
      method: json['method'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => CleCalendarEventDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CleCalendarDtoToJson(_CleCalendarDto instance) =>
    <String, dynamic>{
      'version': instance.version,
      'prodid': instance.prodid,
      'calscale': instance.calscale,
      'method': instance.method,
      'data': instance.data,
    };

_CleCalendarEventDto _$CleCalendarEventDtoFromJson(Map<String, dynamic> json) =>
    _CleCalendarEventDto(
      type: json['type'] as String,
      dtstamp: json['dtstamp'] == null
          ? null
          : CleCalendarDtDto.fromJson(json['dtstamp'] as Map<String, dynamic>),
      dtstart: json['dtstart'] == null
          ? null
          : CleCalendarDtDto.fromJson(json['dtstart'] as Map<String, dynamic>),
      dtend: json['dtend'] == null
          ? null
          : CleCalendarDtDto.fromJson(json['dtend'] as Map<String, dynamic>),
      summary: json['summary'] as String?,
      uid: json['uid'] as String?,
      description: json['description'] as String?,
      rrule: json['rrule'] as String?,
      lastModified: json['lastModified'] == null
          ? null
          : CleCalendarDtDto.fromJson(
              json['lastModified'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CleCalendarEventDtoToJson(
        _CleCalendarEventDto instance) =>
    <String, dynamic>{
      'type': instance.type,
      'dtstamp': instance.dtstamp,
      'dtstart': instance.dtstart,
      'dtend': instance.dtend,
      'summary': instance.summary,
      'uid': instance.uid,
      'description': instance.description,
      'rrule': instance.rrule,
      'lastModified': instance.lastModified,
    };

_CleCalendarDtDto _$CleCalendarDtDtoFromJson(Map<String, dynamic> json) =>
    _CleCalendarDtDto(
      dt: json['dt'] as String,
      tzid: json['tzid'] as String?,
    );

Map<String, dynamic> _$CleCalendarDtDtoToJson(_CleCalendarDtDto instance) =>
    <String, dynamic>{
      'dt': instance.dt,
      'tzid': instance.tzid,
    };
