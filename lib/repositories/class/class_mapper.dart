import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/models/class/dto_entity.dart';

class ClassesMapper {
  static Classes fromDto(DateTime lastUpdated, KoanCalendarDto dto) {
    final items =
        dto.data.where(_isClassEvent).map(ClassItemMapper.fromDto).toList();

    return Classes(
      lastUpdated: lastUpdated,
      items: items,
    );
  }

  static bool _isClassEvent(KoanCalendarEventDto dto) =>
      !(dto.summary?.contains('[アンケート]') ?? true);
}

class ClassItemMapper {
  static ClassItem fromDto(KoanCalendarEventDto dto) {
    if (!_isClassEvent(dto)) {
      throw ArgumentError('DTO is not a class event');
    }

    final startDate = _fixStartTime(DateTime.parse(dto.dtstart!.dt));
    final endDate = _fixEndTime(DateTime.parse(dto.dtend!.dt));

    return ClassItem(
      startDate: startDate,
      endDate: endDate,
      summary: dto.summary ?? '',
      uid: dto.uid ?? '',
      location: dto.location,
      classPeriod: _getCalPeriod(startDate, endDate),
      classStatus: _getClassStatus(dto.summary ?? ''),
    );
  }

  static bool _isClassEvent(KoanCalendarEventDto dto) =>
      !(dto.summary?.contains('[アンケート]') ?? true);

  static DateTime _fixStartTime(DateTime dtStart) {
    const adjustments = {
      (13, 0): Duration(minutes: 30), // 3限
      (14, 40): Duration(minutes: 30), // 4限
      (16, 20): Duration(minutes: 30), // 5限
      (18, 0): Duration(minutes: 30), // 6限
    };

    final key = (dtStart.hour, dtStart.minute);
    return adjustments.containsKey(key)
        ? dtStart.add(adjustments[key]!)
        : dtStart;
  }

  static DateTime _fixEndTime(DateTime dtEnd) {
    const adjustments = {
      (14, 30): Duration(minutes: 30), // 3限
      (16, 10): Duration(minutes: 30), // 4限
      (17, 50): Duration(minutes: 30), // 5限
      (19, 30): Duration(minutes: 30), // 6限
    };

    final key = (dtEnd.hour, dtEnd.minute);
    return adjustments.containsKey(key) ? dtEnd.add(adjustments[key]!) : dtEnd;
  }

  static int _getCalPeriod(DateTime dtStart, DateTime dtEnd) {
    const periods = {
      (8, 50, 10, 20): 1,
      (10, 30, 12, 0): 2,
      (13, 30, 15, 0): 3,
      (15, 10, 16, 40): 4,
      (16, 50, 18, 20): 5,
      (18, 30, 20, 0): 6,
      (20, 10, 21, 40): 7,
    };

    final key = (dtStart.hour, dtStart.minute, dtEnd.hour, dtEnd.minute);
    return periods[key] ?? 0;
  }

  static ClassStatus _getClassStatus(String summary) {
    if (summary.contains('[教変]')) {
      return ClassStatus.classroomChange;
    } else if (summary.contains('[休]')) {
      return ClassStatus.classCancel;
    } else {
      return ClassStatus.none;
    }
  }
}
