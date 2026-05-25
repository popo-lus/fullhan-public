import 'dart:async';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fullhan/models/assignment/app_entity.dart';
import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/use_cases/assignment/use_case.dart';
import 'package:fullhan/use_cases/class/use_case.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'view_model.g.dart';
part 'view_model.freezed.dart';

@freezed
abstract class HomePageState with _$HomePageState {
  const factory HomePageState({
    @Default(false) bool isClassesLoading,
    @Default(false) bool isAssignmentsLoading,
    Result<Classes>? classes,
    Result<Assignments>? assignments,
  }) = _HomePageState;
}

@riverpod
class HomePageVM extends _$HomePageVM {
  ClassUseCase get classUseCase => ref.read(classUseCaseProvider);
  AssignmentUseCase get assignmentUseCase =>
      ref.read(assignmentUseCaseProvider);
  SettingsRepository get settingsRepo => ref.read(settingsRepositoryProvider);

  @override
  Future<HomePageState> build() async {
    ref
      ..watch(classUseCaseProvider)
      ..watch(assignmentUseCaseProvider);

    const initialState = HomePageState(
      isClassesLoading: true,
      isAssignmentsLoading: true,
    );
    state = const AsyncValue.data(initialState);

    final urls = _getValidUrl();

    await Future.wait([
      _loadClasses(urls['koanIcsUrl']!),
      _loadAssignments(urls['cleIcsUrl']!),
    ]);

    return state.value!;
  }

  void refresh() {
    ref.invalidateSelf();
  }

  Map<String, String> _getValidUrl() {
    final settings = settingsRepo.getSettings();
    switch (settings) {
      case Ok<Settings>():
        final koanIcsUrl = settings.value.koanIcsUrl;
        if (koanIcsUrl == null || koanIcsUrl.isEmpty) {
          throw Exception('koan ICS URL is not set');
        }
        final cleIcsUrl = settings.value.cleIcsUrl;
        if (cleIcsUrl == null || cleIcsUrl.isEmpty) {
          throw Exception('cle ICS URL is not set');
        }
        return {
          'koanIcsUrl': koanIcsUrl,
          'cleIcsUrl': cleIcsUrl,
        };
      case Error<Settings>():
        throw settings.error;
    }
  }

  Future<void> _loadClasses(String url) async {
    final data = await classUseCase.getClassesForDate(url, DateTime.now());
    switch (data) {
      case Ok<Classes>():
        state = AsyncValue.data(
          state.value!.copyWith(
            isClassesLoading: false,
            classes: Result.ok(data.value),
          ),
        );
      case Error<Classes>():
        state = AsyncValue.data(
          state.value!.copyWith(
            isClassesLoading: false,
            classes: Result.error(data.error),
          ),
        );
    }
  }

  Future<void> _loadAssignments(String url) async {
    final data =
        await assignmentUseCase.getAssignmentsForDate(url, DateTime.now());
    switch (data) {
      case Ok<Assignments>():
        state = AsyncValue.data(
          state.value!.copyWith(
            isAssignmentsLoading: false,
            assignments: Result.ok(data.value),
          ),
        );
      case Error<Assignments>():
        state = AsyncValue.data(
          state.value!.copyWith(
            isAssignmentsLoading: false,
            assignments: Result.error(data.error),
          ),
        );
    }
  }
}
