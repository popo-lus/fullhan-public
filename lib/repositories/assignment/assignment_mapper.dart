import 'package:fullhan/models/assignment/app_entity.dart';
import 'package:fullhan/models/assignment/dto_entity.dart';

class AssignmentsMapper {
  static Assignments fromDto(DateTime lastUpdated, CleCalendarDto dto) {
    final items = dto.data
        .where(_isAssignmentEvent)
        .map(AssignmentItemMapper.fromDto)
        .toList();

    return Assignments(lastUpdated: lastUpdated, items: items);
  }

  static bool _isAssignmentEvent(CleCalendarEventDto dto) =>
      dto.type == 'VEVENT';
}

class AssignmentItemMapper {
  static AssignmentItem fromDto(CleCalendarEventDto dto) {
    if (!_isAssignmentEvent(dto)) {
      throw ArgumentError('DTO is not an assignment');
    }

    return AssignmentItem(
      date: DateTime.parse(dto.dtstart?.dt ?? ''),
      summary: dto.summary ?? '',
      uid: dto.uid ?? '',
      description: dto.description,
    );
  }

  static bool _isAssignmentEvent(CleCalendarEventDto dto) =>
      dto.type == 'VEVENT';
}
