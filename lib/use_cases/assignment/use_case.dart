import 'package:fullhan/models/assignment/app_entity.dart';
import 'package:fullhan/repositories/assignment/repository.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'use_case.g.dart';

@riverpod
AssignmentUseCase assignmentUseCase(Ref ref) => AssignmentUseCase(
      repository: ref.watch(assignmentRepositoryProvider),
    );

class AssignmentUseCase {
  AssignmentUseCase({
    required AssignmentRepository repository,
  }) : _repository = repository;

  final AssignmentRepository _repository;

  Future<Result<Assignments>> getAssignmentsForDate(
    String url,
    DateTime date,
  ) async {
    final result = await _repository.getAssignments(url);
    switch (result) {
      case Ok<Assignments>():
        final fixedItems = result.value.items
            .where(
              (assignment) =>
                  assignment.date.day == date.day &&
                  assignment.date.month == date.month &&
                  assignment.date.year == date.year,
            )
            .toList()
          ..sort(
            (a, b) => a.date.compareTo(b.date),
          );

        return Result.ok(result.value.copyWith(items: fixedItems));
      case Error<Assignments>():
        return Result.error(result.error);
    }
  }

  Future<Result<Assignments>> getAssignmentsTwoDaysFromNow(
    String url,
    DateTime date,
  ) async {
    final result = await _repository.getAssignments(url);
    switch (result) {
      case Ok<Assignments>():
        final twoDaysFromNow = date.add(const Duration(days: 2));

        final fixedItems = result.value.items
            .where(
              (assignment) =>
                  !assignment.date.isBefore(date) &&
                  !assignment.date.isAfter(twoDaysFromNow),
            )
            .toList()
          ..sort(
            (a, b) => a.date.compareTo(b.date),
          );

        return Result.ok(result.value.copyWith(items: fixedItems));
      case Error<Assignments>():
        return Result.error(result.error);
    }
  }

  Future<Result<Assignments>> getAssignmentsTwoDaysFromToday(
    String url,
    DateTime date,
  ) async {
    final result = await _repository.getAssignments(url);
    switch (result) {
      case Ok<Assignments>():
        final dateOnly = DateTime(date.year, date.month, date.day);
        final twoDaysFromNow = dateOnly.add(const Duration(days: 2));

        final fixedItems = result.value.items
            .where(
              (assignment) =>
                  !assignment.date.isBefore(dateOnly) &&
                  !assignment.date.isAfter(twoDaysFromNow),
            )
            .toList()
          ..sort(
            (a, b) => a.date.compareTo(b.date),
          );

        return Result.ok(result.value.copyWith(items: fixedItems));
      case Error<Assignments>():
        return Result.error(result.error);
    }
  }
}
