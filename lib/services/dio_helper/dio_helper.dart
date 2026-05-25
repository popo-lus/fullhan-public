import 'dart:async';
import 'package:dio/dio.dart';
import 'package:fullhan/providers/dio/provider.dart';
import 'package:fullhan/utils/result.dart';
import 'package:icalendar_parser/icalendar_parser.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_helper.g.dart';

@riverpod
DioHelper dioHelper(Ref ref) => DioHelper(
      dio: ref.watch(dioProvider),
    );

class DioHelper {
  DioHelper({
    required Dio dio,
  }) : _dio = dio;

  final Dio _dio;

  Future<Result<T?>> get<T>(
    String path, {
    required T Function(Map<String, dynamic> json) converter,
    Options? options,
  }) async {
    try {
      final res = await _dio.get(path, options: options);
      if (res.data == null) {
        return Result.error(Exception('Data is null')); // TODO: Exceptionを外部で定義
      }
      final converted = converter(res.data as Map<String, dynamic>);
      return Result.ok(converted);
    } on DioException catch (e) {
      return Result.error(e);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<T?>> getIcs<T>(
    String path, {
    required T Function(Map<String, dynamic> json) converter,
    Options? options,
  }) async {
    try {
      final res = await _dio.get(path, options: options);
      if (res.data == null) {
        return Result.error(Exception('Data is null')); // TODO: Exceptionを外部で定義
      }

      final icalJson = ICalendar.fromString(res.data).toJson();
      final converted = converter(icalJson);
      return Result.ok(converted);
    } on DioException catch (e) {
      return Result.error(e);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
