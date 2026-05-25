// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dto_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KoanCalendarDto _$KoanCalendarDtoFromJson(Map<String, dynamic> json) =>
    _KoanCalendarDto(
      version: json['version'] as String,
      prodid: json['prodid'] as String,
      calscale: json['calscale'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => KoanCalendarEventDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$KoanCalendarDtoToJson(_KoanCalendarDto instance) =>
    <String, dynamic>{
      'version': instance.version,
      'prodid': instance.prodid,
      'calscale': instance.calscale,
      'data': instance.data,
    };

_KoanCalendarEventDto _$KoanCalendarEventDtoFromJson(
        Map<String, dynamic> json) =>
    _KoanCalendarEventDto(
      type: json['type'] as String,
      dtstamp: json['dtstamp'] == null
          ? null
          : KoanCalendarDtDto.fromJson(json['dtstamp'] as Map<String, dynamic>),
      uid: json['uid'] as String?,
      summary: json['summary'] as String?,
      description: json['description'] as String?,
      location: json['location'] as String?,
      lastModified: json['lastModified'] == null
          ? null
          : KoanCalendarDtDto.fromJson(
              json['lastModified'] as Map<String, dynamic>),
      dtstart: json['dtstart'] == null
          ? null
          : KoanCalendarDtDto.fromJson(json['dtstart'] as Map<String, dynamic>),
      dtend: json['dtend'] == null
          ? null
          : KoanCalendarDtDto.fromJson(json['dtend'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KoanCalendarEventDtoToJson(
        _KoanCalendarEventDto instance) =>
    <String, dynamic>{
      'type': instance.type,
      'dtstamp': instance.dtstamp,
      'uid': instance.uid,
      'summary': instance.summary,
      'description': instance.description,
      'location': instance.location,
      'lastModified': instance.lastModified,
      'dtstart': instance.dtstart,
      'dtend': instance.dtend,
    };

_KoanCalendarDtDto _$KoanCalendarDtDtoFromJson(Map<String, dynamic> json) =>
    _KoanCalendarDtDto(
      dt: json['dt'] as String,
      tzid: json['tzid'] as String?,
    );

Map<String, dynamic> _$KoanCalendarDtDtoToJson(_KoanCalendarDtDto instance) =>
    <String, dynamic>{
      'dt': instance.dt,
      'tzid': instance.tzid,
    };
