import 'package:fullhan/models/legacy/settings/entity.dart';
import 'package:fullhan/models/settings/app_entity.dart';

/// レガシー設定から現在の設定への移行ユーティリティクラス
class SettingsMigration {
  /// LegacySettingsから新しいSettingsに移行する
  ///
  /// [legacySettings] 以前のバージョンの設定データ
  /// 戻り値: 新しい形式の設定データ
  static Settings migrateFromLegacy(LegacySettings legacySettings) => Settings(
        // URL設定の移行
        koanIcsUrl: legacySettings.koanIcsUrl.isEmpty
            ? null
            : legacySettings.koanIcsUrl,
        cleIcsUrl:
            legacySettings.cleIcsUrl.isEmpty ? null : legacySettings.cleIcsUrl,

        // 基本設定の移行
        isActivated: legacySettings.activated,
        isNotificationEnabled: legacySettings.notification,

        // 授業通知設定の移行
        isClassNotificationEnabled: legacySettings.koanNotification,

        // 課題通知設定の移行（名前が変更された）
        isAssignmentNotificationBefore10MinEnabled:
            legacySettings.cleNotificationBefore10Min,
        isAssignmentNotificationBefore60MinEnabled:
            legacySettings.cleNotificationBefore60Min,
        isAssignmentNotificationBefore12HourEnabled:
            legacySettings.cleNotificationBefore12Hour,

        // 時間割設定の移行
        maxClassesInTimetable: legacySettings.koanTimetableMaxClass,
        shouldShowSaturdayInTimetable:
            legacySettings.isKoanTimetableShowSaturday,

        // 新規追加された設定（デフォルト値を使用）
        // ignore: avoid_redundant_argument_values
        shouldShowTimeInTimetable: false, // 新規追加のためデフォルト値
      );

  /// 移行が必要かどうかを判定する
  ///
  /// [json] 設定データのJSONマップ
  /// 戻り値: レガシー形式の場合true、現在の形式の場合false
  static bool isLegacyFormat(Map<String, dynamic> json) =>
      json.containsKey('activated') ||
      json.containsKey('notification') ||
      json.containsKey('koanNotification') ||
      json.containsKey('cleNotificationBefore10Min') ||
      json.containsKey('cleNotificationBefore60Min') ||
      json.containsKey('cleNotificationBefore12Hour') ||
      json.containsKey('koanTimetableMaxClass') ||
      json.containsKey('isKoanTimetableShowSaturday');

  /// JSONから設定を読み込み、必要に応じて移行を実行する
  ///
  /// [json] 設定データのJSONマップ
  /// 戻り値: 現在の形式の設定データ
  static Settings fromJsonWithMigration(Map<String, dynamic> json) {
    if (isLegacyFormat(json)) {
      // レガシー形式の場合は移行処理を実行
      final legacySettings = LegacySettings.fromJson(json);
      return migrateFromLegacy(legacySettings);
    } else {
      // 現在の形式の場合はそのまま読み込み
      return Settings.fromJson(json);
    }
  }

  /// 移行のマッピング情報を取得する（デバッグ・ログ用）
  ///
  /// 戻り値: レガシーキーから新しいキーへのマッピング情報
  static Map<String, String> getMigrationMapping() => {
        'activated': 'isActivated',
        'notification': 'isNotificationEnabled',
        'koanNotification': 'isClassNotificationEnabled',
        'cleNotificationBefore10Min':
            'isAssignmentNotificationBefore10MinEnabled',
        'cleNotificationBefore60Min':
            'isAssignmentNotificationBefore60MinEnabled',
        'cleNotificationBefore12Hour':
            'isAssignmentNotificationBefore12HourEnabled',
        'koanTimetableMaxClass': 'maxClassesInTimetable',
        'isKoanTimetableShowSaturday': 'shouldShowSaturdayInTimetable',
        // 新規追加
        'shouldShowTimeInTimetable': '(新規追加: デフォルト値 false)',
      };

  /// 移行結果の詳細情報を取得する（デバッグ用）
  ///
  /// [legacySettings] 移行前の設定
  /// [migratedSettings] 移行後の設定
  /// 戻り値: 移行の詳細情報
  static Map<String, dynamic> getMigrationDetails(
    LegacySettings legacySettings,
    Settings migratedSettings,
  ) =>
      {
        'migrationTimestamp': DateTime.now().toIso8601String(),
        'legacyVersion': 'LegacySettings',
        'currentVersion': 'Settings',
        'changes': {
          'koanIcsUrl': {
            'before': legacySettings.koanIcsUrl,
            'after': migratedSettings.koanIcsUrl,
            'note': 'Empty string converted to null',
          },
          'cleIcsUrl': {
            'before': legacySettings.cleIcsUrl,
            'after': migratedSettings.cleIcsUrl,
            'note': 'Empty string converted to null',
          },
          'activated → isActivated': {
            'before': legacySettings.activated,
            'after': migratedSettings.isActivated,
          },
          'notification → isNotificationEnabled': {
            'before': legacySettings.notification,
            'after': migratedSettings.isNotificationEnabled,
          },
          'koanNotification → isClassNotificationEnabled': {
            'before': legacySettings.koanNotification,
            'after': migratedSettings.isClassNotificationEnabled,
          },
          'cleNotificationBefore10Min → isAssignmentNotificationBefore10MinEnabled':
              {
            'before': legacySettings.cleNotificationBefore10Min,
            'after':
                migratedSettings.isAssignmentNotificationBefore10MinEnabled,
          },
          'cleNotificationBefore60Min → isAssignmentNotificationBefore60MinEnabled':
              {
            'before': legacySettings.cleNotificationBefore60Min,
            'after':
                migratedSettings.isAssignmentNotificationBefore60MinEnabled,
          },
          'cleNotificationBefore12Hour → isAssignmentNotificationBefore12HourEnabled':
              {
            'before': legacySettings.cleNotificationBefore12Hour,
            'after':
                migratedSettings.isAssignmentNotificationBefore12HourEnabled,
          },
          'koanTimetableMaxClass → maxClassesInTimetable': {
            'before': legacySettings.koanTimetableMaxClass,
            'after': migratedSettings.maxClassesInTimetable,
          },
          'isKoanTimetableShowSaturday → shouldShowSaturdayInTimetable': {
            'before': legacySettings.isKoanTimetableShowSaturday,
            'after': migratedSettings.shouldShowSaturdayInTimetable,
          },
          'shouldShowTimeInTimetable': {
            'before': 'N/A (新規追加)',
            'after': migratedSettings.shouldShowTimeInTimetable,
            'note': 'New property with default value',
          },
        },
      };
}
