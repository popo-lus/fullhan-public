import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/repositories/class/repository.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'use_case.g.dart';

@riverpod
ClassUseCase classUseCase(Ref ref) => ClassUseCase(
      repository: ref.watch(classRepositoryProvider),
    );

class ClassUseCase {
  ClassUseCase({
    required ClassRepository repository,
  }) : _repository = repository;

  final ClassRepository _repository;

  Future<Result<Classes>> getClassesForDate(
    String url,
    DateTime date,
  ) async {
    final result = await _repository.getClasses(url);
    switch (result) {
      case Ok<Classes>():
        final filteredItems = result.value.items
            .where(
              (classItem) =>
                  classItem.startDate.day == date.day &&
                  classItem.startDate.month == date.month &&
                  classItem.startDate.year == date.year,
            )
            .toList();
        final fixedItems = _removeDuplicates(filteredItems)
          ..sort(
            (a, b) => a.startDate.compareTo(b.startDate),
          );

        return Result.ok(
          Classes(
            items: fixedItems,
            lastUpdated: result.value.lastUpdated,
          ),
        );
      case Error<Classes>():
        return Result.error(result.error);
    }
  }

  Future<Result<Classes>> getClassesTwoDaysFromNow(
    String url,
    DateTime date,
  ) async {
    final result = await _repository.getClasses(url);
    switch (result) {
      case Ok<Classes>():
        final twoDaysFromNow = date.add(const Duration(days: 2));

        final filteredItems = result.value.items
            .where(
              (classItem) =>
                  !classItem.startDate.isBefore(date) &&
                  !classItem.endDate.isAfter(twoDaysFromNow),
            )
            .toList();
        final fixedItems = _removeDuplicates(filteredItems)
          ..sort(
            (a, b) => a.startDate.compareTo(b.startDate),
          );

        return Result.ok(
          Classes(
            items: fixedItems,
            lastUpdated: result.value.lastUpdated,
          ),
        );
      case Error<Classes>():
        return Result.error(result.error);
    }
  }

  Future<Result<Classes>> getClassesTwoDaysFromToday(
    String url,
    DateTime date,
  ) async {
    final result = await _repository.getClasses(url);
    switch (result) {
      case Ok<Classes>():
        final dateOnly = DateTime(date.year, date.month, date.day);
        final twoDaysFromNow = dateOnly.add(const Duration(days: 2));

        final filteredItems = result.value.items
            .where(
              (classItem) =>
                  !classItem.startDate.isBefore(dateOnly) &&
                  !classItem.endDate.isAfter(twoDaysFromNow),
            )
            .toList();
        final fixedItems = _removeDuplicates(filteredItems)
          ..sort(
            (a, b) => a.startDate.compareTo(b.startDate),
          );

        return Result.ok(
          Classes(
            items: fixedItems,
            lastUpdated: result.value.lastUpdated,
          ),
        );
      case Error<Classes>():
        return Result.error(result.error);
    }
  }

  Future<Result<Classes>> getClassesForWeek(
    String url,
    DateTime date,
  ) async {
    final result = await _repository.getClasses(url);
    switch (result) {
      case Ok<Classes>():
        final dateOnly = DateTime(date.year, date.month, date.day);
        final weekStart =
            dateOnly.subtract(Duration(days: dateOnly.weekday - 1));
        final nextWeekStart = weekStart.add(const Duration(days: 7));

        final filteredItems = result.value.items
            .where(
              (classItem) =>
                  !classItem.startDate.isBefore(weekStart) &&
                  !classItem.endDate.isAfter(nextWeekStart),
            )
            .toList();
        final fixedItems = _removeDuplicates(filteredItems)
          ..sort(
            (a, b) => a.startDate.compareTo(b.startDate),
          );

        return Result.ok(
          Classes(
            items: fixedItems,
            lastUpdated: result.value.lastUpdated,
          ),
        );
      case Error<Classes>():
        return Result.error(result.error);
    }
  }

  List<ClassItem> _removeDuplicates(List<ClassItem> items) {
    final Map<String, ClassItem> uniqueItems = {};
    for (final item in items) {
      final key = '${item.startDate}_${item.endDate}';
      if (!uniqueItems.containsKey(key)) {
        uniqueItems[key] = item;
      } else if (item.classStatus != ClassStatus.none &&
          uniqueItems[key]!.classStatus == ClassStatus.none) {
        uniqueItems[key] = item;
      }
    }
    return uniqueItems.values.toList();
  }
}
