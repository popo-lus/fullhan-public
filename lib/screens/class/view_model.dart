import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/use_cases/class/use_case.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'view_model.g.dart';
part 'view_model.freezed.dart';

@freezed
abstract class ClassPageState with _$ClassPageState {
  const factory ClassPageState({
    required Classes classes,
  }) = _ClassPageState;
}

@riverpod
class ClassPageVM extends _$ClassPageVM {
  ClassUseCase get classUseCase => ref.read(classUseCaseProvider);
  SettingsRepository get settingsRepo => ref.read(settingsRepositoryProvider);

  @override
  Future<ClassPageState> build(DateTime date, bool isWeekSelected) async {
    ref.watch(classUseCaseProvider);

    final url = _getValidKoanUrl();

    if (isWeekSelected) {
      final weekClasses = await classUseCase.getClassesForWeek(url, date);
      switch (weekClasses) {
        case Ok<Classes>():
          return ClassPageState(classes: weekClasses.value);
        case Error<Classes>():
          throw weekClasses.error;
      }
    } else {
      final aDayClasses = await classUseCase.getClassesForDate(url, date);
      switch (aDayClasses) {
        case Ok<Classes>():
          return ClassPageState(classes: aDayClasses.value);
        case Error<Classes>():
          throw aDayClasses.error;
      }
    }
  }

  void refresh() {
    ref.invalidateSelf();
  }

  String _getValidKoanUrl() {
    final settings = settingsRepo.getSettings();
    switch (settings) {
      case Ok<Settings>():
        final url = settings.value.koanIcsUrl;
        if (url == null || url.isEmpty) {
          throw Exception('koan ICS URL is not set');
        }
        return url;
      case Error<Settings>():
        throw settings.error;
    }
  }
}
