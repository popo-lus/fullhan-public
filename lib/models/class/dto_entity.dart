import 'package:freezed_annotation/freezed_annotation.dart';

part 'dto_entity.freezed.dart';
part 'dto_entity.g.dart';

@freezed
abstract class KoanCalendarDto with _$KoanCalendarDto {
  const factory KoanCalendarDto({
    required String version,
    required String prodid,
    required String calscale,
    required List<KoanCalendarEventDto> data,
  }) = _KoanCalendarDto;

  factory KoanCalendarDto.fromJson(Map<String, dynamic> json) =>
      _$KoanCalendarDtoFromJson(json);
}

@freezed
abstract class KoanCalendarEventDto with _$KoanCalendarEventDto {
  const factory KoanCalendarEventDto({
    required String type,
    KoanCalendarDtDto? dtstamp,
    String? uid,
    String? summary,
    String? description,
    String? location,
    KoanCalendarDtDto? lastModified,
    KoanCalendarDtDto? dtstart,
    KoanCalendarDtDto? dtend,
  }) = _KoanCalendarEventDto;

  factory KoanCalendarEventDto.fromJson(Map<String, dynamic> json) =>
      _$KoanCalendarEventDtoFromJson(json);
}

@freezed
abstract class KoanCalendarDtDto with _$KoanCalendarDtDto {
  const factory KoanCalendarDtDto({
    required String dt,
    String? tzid,
  }) = _KoanCalendarDtDto;

  factory KoanCalendarDtDto.fromJson(Map<String, dynamic> json) =>
      _$KoanCalendarDtDtoFromJson(json);
}
