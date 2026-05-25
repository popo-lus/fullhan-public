import 'dart:async';
import 'dart:convert';
import 'package:fullhan/models/legacy/settings/migration.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/services/shared_prefs/service.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'repository.g.dart';

@riverpod
SettingsRepository settingsRepository(Ref ref) => SettingsRepository(
      apiService: ref.watch(sharedPreferencesServiceProvider),
    );

class SettingsRepository {
  SettingsRepository({
    required SharedPreferencesService apiService,
  }) : _apiService = apiService;

  final SharedPreferencesService _apiService;

  Result<Settings> getSettings() {
    final result = _apiService.load('settings');
    switch (result) {
      case Ok<String?>():
        if (result.value == null) {
          return const Result.ok(Settings());
        }

        // ver1.0.1時代のレガシー設定を検出
        if (SettingsMigration.isLegacyFormat(jsonDecode(result.value!))) {
          final legacySettings = SettingsMigration.fromJsonWithMigration(
            jsonDecode(result.value!),
          );
          unawaited(saveSettings(legacySettings));
          return Result.ok(legacySettings);
        }

        final settings = Settings.fromJson(jsonDecode(result.value!));
        return Result.ok(settings);
      case Error<String?>():
        return Result.error(result.error);
    }
  }

  Future<Result<void>> saveSettings(Settings settings) async {
    final result =
        await _apiService.save('settings', jsonEncode(settings.toJson()));
    return result;
  }
}
