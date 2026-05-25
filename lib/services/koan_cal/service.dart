import 'package:fullhan/models/class/dto_entity.dart';
import 'package:fullhan/services/dio_helper/dio_helper.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service.g.dart';

@riverpod
KoanCalendarService koanCalendarService(Ref ref) => KoanCalendarService(
      dioHelper: ref.watch(dioHelperProvider),
    );

class KoanCalendarService {
  KoanCalendarService({
    required DioHelper dioHelper,
  }) : _dioHelper = dioHelper;
  final DioHelper _dioHelper;
  final _fromJson = KoanCalendarDto.fromJson;

  Future<Result<KoanCalendarDto?>> getKoanCalendar(String url) async =>
      _dioHelper.getIcs<KoanCalendarDto>(url, converter: _fromJson);
}
