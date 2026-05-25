import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:fullhan/models/assignment/app_entity.dart';
import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/services/watch_os_connectivity/service.dart';
import 'package:fullhan/use_cases/assignment/use_case.dart';
import 'package:fullhan/use_cases/class/use_case.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'feature.g.dart';

@riverpod
WatchOsConnectivityFeature watchOsConnectivityFeature(
  Ref ref,
) =>
    WatchOsConnectivityFeature(
      service: ref.watch(watchOsConnectivityServiceProvider),
      classUseCase: ref.watch(classUseCaseProvider),
      assignmentUseCase: ref.watch(assignmentUseCaseProvider),
      settingsRepository: ref.watch(settingsRepositoryProvider),
    );

WatchOsConnectivityFeature watchOsConnectivityFeatureProviderWithoutRef(
  ProviderContainer ref,
) =>
    WatchOsConnectivityFeature(
      service: ref.read(watchOsConnectivityServiceProvider),
      classUseCase: ref.read(classUseCaseProvider),
      assignmentUseCase: ref.read(assignmentUseCaseProvider),
      settingsRepository: ref.read(settingsRepositoryProvider),
    );

class WatchOsConnectivityFeature {
  WatchOsConnectivityFeature({
    required WatchOsConnectivityService service,
    required ClassUseCase classUseCase,
    required AssignmentUseCase assignmentUseCase,
    required SettingsRepository settingsRepository,
  })  : _service = service,
        _classUseCase = classUseCase,
        _assignmentUseCase = assignmentUseCase,
        _settingsRepository = settingsRepository {
    unawaited(_init());
  }

  final WatchOsConnectivityService _service;
  final ClassUseCase _classUseCase;
  final AssignmentUseCase _assignmentUseCase;
  final SettingsRepository _settingsRepository;

  Future<void> _init() async {
    await _service.configureAndActivateSession();

    // Apple Watchからのメッセージを監視
    _service.messageReceived.listen((message) async {
      try {
        if (message.data['type'] == 'data_request') {
          final result = await sendDataToWatchOs();
          if (result case Error<void>()) {
            log('WatchOSへのデータ送信に失敗: ${result.error}');
          } else {
            log('WatchOSへのデータ送信に成功');
          }
        }
      } on Exception catch (e) {
        log('WatchOSからのメッセージ処理中にエラー: $e');
      }
    });
  }

  Future<Result<void>> sendDataToWatchOs() async {
    try {
      await _service.configureAndActivateSession();
      final isReachable = await _service.getReachability();

      if (isReachable case Error<bool>()) {
        return Result.error(isReachable.error);
      } else if (!(isReachable as Ok<bool>).value) {
        return Result.error(Exception('Apple Watchは到達可能ではありません'));
      }

      final settings = _settingsRepository.getSettings();

      switch (settings) {
        case Ok<Settings>():
          final koanIcsUrl = settings.value.koanIcsUrl;
          final cleIcsUrl = settings.value.cleIcsUrl;

          if (koanIcsUrl != null && cleIcsUrl != null) {
            final classes = await _classUseCase.getClassesTwoDaysFromToday(
              koanIcsUrl,
              DateTime.now(),
            );
            if (classes case Error<Classes>()) {
              return Result.error(classes.error);
            }

            final assignments =
                await _assignmentUseCase.getAssignmentsTwoDaysFromToday(
              cleIcsUrl,
              DateTime.now(),
            );
            if (assignments case Error<Assignments>()) {
              return Result.error(assignments.error);
            }

            final data = {
              'classes': jsonEncode((classes as Ok<Classes>).value.toJson()),
              'assignments':
                  jsonEncode((assignments as Ok<Assignments>).value.toJson()),
              'lastUpdate': DateTime.now().millisecondsSinceEpoch,
            };

            return _service.updateApplicationContext(data);
          } else {
            return Result.error(Exception('ICS URLが設定されていません'));
          }
        case Error<Settings>():
          return Result.error(Exception('設定の取得に失敗しました'));
      }
    } on Exception catch (e) {
      return Result.error(Exception('データの送信中にエラーが発生しました: $e'));
    }
  }
}
