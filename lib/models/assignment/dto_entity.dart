import 'package:freezed_annotation/freezed_annotation.dart';

part 'dto_entity.freezed.dart';
part 'dto_entity.g.dart';

@freezed
abstract class CleCalendarDto with _$CleCalendarDto {
  const factory CleCalendarDto({
    required String version,
    required String prodid,
    required String calscale,
    required String method,
    required List<CleCalendarEventDto> data,
  }) = _CleCalendarDto;

  factory CleCalendarDto.fromJson(Map<String, dynamic> json) =>
      _$CleCalendarDtoFromJson(json);
}

@freezed
abstract class CleCalendarEventDto with _$CleCalendarEventDto {
  const factory CleCalendarEventDto({
    required String type,
    CleCalendarDtDto? dtstamp,
    CleCalendarDtDto? dtstart,
    CleCalendarDtDto? dtend,
    String? summary,
    String? uid,
    String? description,
    String? rrule,
    CleCalendarDtDto? lastModified,
  }) = _CleCalendarEventDto;

  factory CleCalendarEventDto.fromJson(Map<String, dynamic> json) =>
      _$CleCalendarEventDtoFromJson(json);
}

@freezed
abstract class CleCalendarDtDto with _$CleCalendarDtDto {
  const factory CleCalendarDtDto({
    required String dt,
    String? tzid,
  }) = _CleCalendarDtDto;

  factory CleCalendarDtDto.fromJson(Map<String, dynamic> json) =>
      _$CleCalendarDtDtoFromJson(json);
}
