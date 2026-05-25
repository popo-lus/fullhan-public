import 'dart:convert';
import 'dart:developer';
import 'package:fullhan/models/assignment/app_entity.dart';
import 'package:fullhan/models/assignment/dto_entity.dart';
import 'package:fullhan/repositories/assignment/assignment_mapper.dart';
import 'package:fullhan/services/cle_cal/service.dart';
import 'package:fullhan/services/shared_prefs/service.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'repository.g.dart';

@riverpod
AssignmentRepository assignmentRepository(Ref ref) => AssignmentRepository(
      updateCache: (data) async =>
          ref.read(assignmentRepoCacheProvider.notifier).updateCache(data),
      getCache: () => ref.read(assignmentRepoCacheProvider),
      apiService: ref.watch(cleCalendarServiceProvider),
    );

class AssignmentRepository {
  AssignmentRepository({
    required Future<Result<void>> Function(Assignments data) updateCache,
    required Result<Assignments> Function() getCache,
    required CleCalendarService apiService,
  })  : _updateCache = updateCache,
        _getCache = getCache,
        _apiService = apiService;

  final Future<Result<void>> Function(Assignments data) _updateCache;
  final Result<Assignments> Function() _getCache;
  final CleCalendarService _apiService;

  Future<Result<Assignments>> getAssignments(String url) async {
    final cacheData = _getCache();
    final useCache =
        (cacheData is Ok<Assignments>) && _isCacheValid(cacheData.value);
    if (useCache) {
      log('cache hit');
      return Result.ok(cacheData.value);
    }

    final result = await _apiService.getCleCalendar(url);
    switch (result) {
      case Ok<CleCalendarDto?>():
        if (result.value == null) {
          return Result.error(Exception('No data received from API'));
        }
        final data = AssignmentsMapper.fromDto(DateTime.now(), result.value!);
        await _updateCache(data);
        return Result.ok(data);
      case Error<CleCalendarDto?>():
        return Result.error(result.error);
    }
  }

  bool _isCacheValid(Assignments assignments) => assignments.lastUpdated
      .isAfter(DateTime.now().subtract(const Duration(minutes: 30)));
}

@Riverpod(keepAlive: true)
class AssignmentRepoCache extends _$AssignmentRepoCache {
  @override
  Result<Assignments> build() {
    final cacheData =
        ref.watch(sharedPreferencesServiceProvider).load('cle_calendar_cache');
    if (cacheData is Ok<String?> && cacheData.value != null) {
      try {
        final jsonMap = json.decode(cacheData.value!);
        return Result.ok(Assignments.fromJson(jsonMap));
      } on Exception catch (e) {
        return Result.error(Exception('Invalid cache format: $e'));
      }
    }
    return Result.error(Exception('No cache found'));
  }

  Future<Result<void>> updateCache(Assignments assignments) async {
    try {
      final saveResult = await ref
          .read(sharedPreferencesServiceProvider)
          .save('cle_calendar_cache', json.encode(assignments.toJson()));

      if (saveResult is Ok) {
        state = Result.ok(assignments);
        return const Result.ok(null);
      } else {
        return Result.error(Exception('Failed to save cache'));
      }
    } on Exception catch (e) {
      return Result.error(Exception('Cache update failed: $e'));
    }
  }
}
