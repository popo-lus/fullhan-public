import 'package:fullhan/providers/shared_prefs/provider.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'service.g.dart';

@riverpod
SharedPreferencesService sharedPreferencesService(Ref ref) =>
    SharedPreferencesService(
      sharedPreferences: ref.watch(sharedPreferencesProvider),
    );

class SharedPreferencesService {
  SharedPreferencesService({
    required SharedPreferences sharedPreferences,
  }) : _sharedPreferences = sharedPreferences;
  final SharedPreferences _sharedPreferences;

  Result<String?> load(String key) {
    try {
      return Result.ok(_sharedPreferences.getString(key));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<void>> save(String key, String? value) async {
    try {
      if (value == null) {
        await _sharedPreferences.remove(key);
      } else {
        await _sharedPreferences.setString(key, value);
      }
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
