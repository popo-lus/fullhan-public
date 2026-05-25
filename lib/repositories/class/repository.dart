import 'dart:convert';
import 'dart:developer';
import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/models/class/dto_entity.dart';
import 'package:fullhan/repositories/class/class_mapper.dart';
import 'package:fullhan/services/koan_cal/service.dart';
import 'package:fullhan/services/shared_prefs/service.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'repository.g.dart';

@riverpod
ClassRepository classRepository(Ref ref) => ClassRepository(
      updateCache: (data) async =>
          ref.read(classesRepoCacheProvider.notifier).updateCache(data),
      getCache: () => ref.read(classesRepoCacheProvider),
      apiService: ref.watch(koanCalendarServiceProvider),
    );

class ClassRepository {
  ClassRepository({
    required Future<Result<void>> Function(Classes data) updateCache,
    required Result<Classes> Function() getCache,
    required KoanCalendarService apiService,
  })  : _updateCache = updateCache,
        _getCache = getCache,
        _apiService = apiService;

  final Future<Result<void>> Function(Classes data) _updateCache;
  final Result<Classes> Function() _getCache;
  final KoanCalendarService _apiService;

  Future<Result<Classes>> getClasses(String url) async {
    final cacheData = _getCache();
    final useCache =
        (cacheData is Ok<Classes>) && _isCacheValid(cacheData.value);
    if (useCache) {
      log('cache hit');
      return Result.ok(cacheData.value);
    }

    final result = await _apiService.getKoanCalendar(url);
    switch (result) {
      case Ok<KoanCalendarDto?>():
        if (result.value == null) {
          return Result.error(Exception('No data received from API'));
        }
        final data = ClassesMapper.fromDto(DateTime.now(), result.value!);
        await _updateCache(data);
        return Result.ok(data);
      case Error<KoanCalendarDto?>():
        return Result.error(result.error);
    }
  }

  bool _isCacheValid(Classes classes) => classes.lastUpdated
      .isAfter(DateTime.now().subtract(const Duration(minutes: 30)));
}

@Riverpod(keepAlive: true)
class ClassesRepoCache extends _$ClassesRepoCache {
  @override
  Result<Classes> build() {
    final cacheData =
        ref.watch(sharedPreferencesServiceProvider).load('koan_calendar_cache');
    if (cacheData is Ok<String?> && cacheData.value != null) {
      try {
        final jsonMap = json.decode(cacheData.value!);
        return Result.ok(Classes.fromJson(jsonMap));
      } on Exception catch (e) {
        return Result.error(Exception('Invalid cache format: $e'));
      }
    }
    return Result.error(Exception('No cache found'));
  }

  Future<Result<void>> updateCache(Classes classes) async {
    try {
      final saveResult = await ref
          .read(sharedPreferencesServiceProvider)
          .save('koan_calendar_cache', json.encode(classes.toJson()));

      if (saveResult is Ok) {
        state = Result.ok(classes);
        return const Result.ok(null);
      } else {
        return Result.error(Exception('Failed to save cache'));
      }
    } on Exception catch (e) {
      return Result.error(Exception('Cache update failed: $e'));
    }
  }
}
