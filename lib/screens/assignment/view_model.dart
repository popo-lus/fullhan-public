import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fullhan/models/assignment/app_entity.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/use_cases/assignment/use_case.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'view_model.g.dart';
part 'view_model.freezed.dart';

@freezed
abstract class AssignmentPageState with _$AssignmentPageState {
  const factory AssignmentPageState({
    required Assignments assignments,
  }) = _AssignmentPageState;
}

@riverpod
class AssignmentPageVM extends _$AssignmentPageVM {
  AssignmentUseCase get assignmentUseCase =>
      ref.read(assignmentUseCaseProvider);
  SettingsRepository get settingsRepo => ref.read(settingsRepositoryProvider);

  @override
  Future<AssignmentPageState> build(DateTime date) async {
    ref.watch(assignmentUseCaseProvider);

    final url = _getValidCleUrl();
    return AssignmentPageState(
      assignments: await _getAssignmentsForDate(url, date),
    );
  }

  String _getValidCleUrl() {
    final settings = settingsRepo.getSettings();
    switch (settings) {
      case Ok<Settings>():
        final url = settings.value.cleIcsUrl;
        if (url == null || url.isEmpty) {
          throw Exception('cle ICS URL is not set');
        }
        return url;
      case Error<Settings>():
        throw settings.error;
    }
  }

  Future<Assignments> _getAssignmentsForDate(String url, DateTime date) async {
    final data = await assignmentUseCase.getAssignmentsForDate(url, date);
    switch (data) {
      case Ok<Assignments>():
        return data.value;
      case Error<Assignments>():
        throw data.error;
    }
  }
}
