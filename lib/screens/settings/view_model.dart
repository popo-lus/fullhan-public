import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/use_cases/assignment/use_case.dart';
import 'package:fullhan/use_cases/class/use_case.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'view_model.g.dart';
part 'view_model.freezed.dart';

@freezed
abstract class SettingsPageState with _$SettingsPageState {
  const factory SettingsPageState({
    required Settings settings,
  }) = _SettingsPageState;
}

@riverpod
class SettingsPageVM extends _$SettingsPageVM {
  SettingsRepository get settingsRepo => ref.read(settingsRepositoryProvider);

  @override
  SettingsPageState build() {
    final settings = settingsRepo.getSettings();
    switch (settings) {
      case Ok<Settings>():
        return SettingsPageState(settings: settings.value);
      case Error<Settings>():
        throw settings.error;
    }
  }

  Future<void> updateSettings(Settings settings) async {
    final result = await settingsRepo.saveSettings(settings);
    switch (result) {
      case Ok<void>():
        state = SettingsPageState(settings: settings);
      case Error<void>():
        throw result.error;
    }
  }

  Future<void> refreshClasses() async {
    ref.invalidate(classUseCaseProvider);
  }

  Future<void> refreshAssignments() async {
    ref.invalidate(assignmentUseCaseProvider);
  }
}
