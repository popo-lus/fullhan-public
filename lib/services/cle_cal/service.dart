import 'package:fullhan/models/assignment/dto_entity.dart';
import 'package:fullhan/services/dio_helper/dio_helper.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service.g.dart';

@riverpod
CleCalendarService cleCalendarService(Ref ref) => CleCalendarService(
      dioHelper: ref.watch(dioHelperProvider),
    );

class CleCalendarService {
  CleCalendarService({
    required DioHelper dioHelper,
  }) : _dioHelper = dioHelper;
  final DioHelper _dioHelper;
  final _fromJson = CleCalendarDto.fromJson;

  Future<Result<CleCalendarDto?>> getCleCalendar(String url) async =>
      _dioHelper.getIcs<CleCalendarDto>(url, converter: _fromJson);
}
