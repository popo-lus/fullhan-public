import 'dart:io';
import 'package:flutter_watch_os_connectivity/flutter_watch_os_connectivity.dart';
import 'package:fullhan/providers/flutter_watch_os_connectivity/provider.dart';
import 'package:fullhan/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service.g.dart';

@riverpod
WatchOsConnectivityService watchOsConnectivityService(Ref ref) =>
    WatchOsConnectivityService(
      flutterWatchOsConnectivity: ref.watch(flutterWatchOsConnectivityProvider),
    );

/// WatchOS Connectivityを管理するサービスクラス
///
/// Apple Watchとの通信機能を提供します。
/// メッセージの送受信、アプリケーションコンテキストの更新、
/// ファイル転送などの機能を含みます。
class WatchOsConnectivityService {
  WatchOsConnectivityService({
    required FlutterWatchOsConnectivity flutterWatchOsConnectivity,
  }) : _flutterWatchOsConnectivity = flutterWatchOsConnectivity;

  final FlutterWatchOsConnectivity _flutterWatchOsConnectivity;

  /// セッションを設定してアクティベート
  Future<Result<void>> configureAndActivateSession() async {
    try {
      await _flutterWatchOsConnectivity.configureAndActivateSession();
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// 現在のアクティベーション状態を取得
  Future<Result<ActivationState>> getActivateState() async {
    try {
      final state = await _flutterWatchOsConnectivity.getActivateState();
      return Result.ok(state);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// ペアリングされたデバイス情報を取得
  Future<Result<WatchOsPairedDeviceInfo>> getPairedDeviceInfo() async {
    try {
      final deviceInfo =
          await _flutterWatchOsConnectivity.getPairedDeviceInfo();
      return Result.ok(deviceInfo);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// Apple Watchの到達可能性を確認
  Future<Result<bool>> getReachability() async {
    try {
      final isReachable = await _flutterWatchOsConnectivity.getReachability();
      return Result.ok(isReachable);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// アプリケーションコンテキストを取得
  Future<Result<ApplicationContext>> getApplicationContext() async {
    try {
      final context = await _flutterWatchOsConnectivity.getApplicationContext();
      return Result.ok(context);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// アプリケーションコンテキストを更新
  ///
  /// [context] 送信するデータマップ
  Future<Result<void>> updateApplicationContext(
    Map<String, dynamic> context,
  ) async {
    try {
      await _flutterWatchOsConnectivity.updateApplicationContext(context);
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// メッセージを送信
  ///
  /// [message] 送信するメッセージマップ
  Future<Result<void>> sendMessage(Map<String, dynamic> message) async {
    try {
      await _flutterWatchOsConnectivity.sendMessage(message);
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// ユーザー情報を転送
  ///
  /// [userInfo] 転送するユーザー情報マップ
  /// [isComplication] コンプリケーション用かどうか
  Future<Result<UserInfoTransfer?>> transferUserInfo(
    Map<String, dynamic> userInfo, {
    bool isComplication = false,
  }) async {
    try {
      final transfer = await _flutterWatchOsConnectivity.transferUserInfo(
        userInfo,
        isComplication: isComplication,
      );
      return Result.ok(transfer);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// 残りコンプリケーション転送回数を取得
  Future<Result<int>> getRemainingComplicationUserInfoTransferCount() async {
    try {
      final count = await _flutterWatchOsConnectivity
          .getRemainingComplicationUserInfoTransferCount();
      return Result.ok(count);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// 進行中のユーザー情報転送一覧を取得
  Future<Result<List<UserInfoTransfer>>>
      getInProgressUserInfoTransfers() async {
    try {
      final transfers =
          await _flutterWatchOsConnectivity.getInProgressUserInfoTransfers();
      return Result.ok(transfers);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  /// アクティベーション状態変更のストリームを取得
  Stream<ActivationState> get activationStateChanged =>
      _flutterWatchOsConnectivity.activationStateChanged;

  /// ペアリングデバイス情報変更のストリームを取得
  Stream<WatchOsPairedDeviceInfo> get pairedDeviceInfoChanged =>
      _flutterWatchOsConnectivity.pairedDeviceInfoChanged;

  /// 到達可能性変更のストリームを取得
  Stream<bool> get reachabilityChanged =>
      _flutterWatchOsConnectivity.reachabilityChanged;

  /// 情報受信のストリームを取得
  Stream<WatchOSMessage> get messageReceived =>
      _flutterWatchOsConnectivity.messageReceived;

  /// アプリケーションコンテキスト更新のストリームを取得
  Stream<ApplicationContext> get applicationContextUpdated =>
      _flutterWatchOsConnectivity.applicationContextUpdated;

  /// ユーザー情報受信のストリームを取得
  Stream<Map<String, dynamic>> get userInfoReceived =>
      _flutterWatchOsConnectivity.userInfoReceived;

  /// ペンディングユーザー情報転送リスト変更のストリームを取得
  Stream<List<UserInfoTransfer>> get pendingUserInfoTransferListChanged =>
      _flutterWatchOsConnectivity.pendingUserInfoTransferListChanged;

  /// ユーザー情報転送完了のストリームを取得
  Stream<UserInfoTransfer> get userInfoTransferDidFinish =>
      _flutterWatchOsConnectivity.userInfoTransferDidFinish;

  /// iOS専用のプラットフォームチェック
  ///
  /// WatchOS ConnectivityはiOSでのみ利用可能
  bool get isIOSPlatform {
    try {
      return Platform.isIOS;
    } on Exception {
      return false;
    }
  }

  /// ヘルパーメソッド: 簡単な課題データを送信
  ///
  /// [assignments] 課題データのリスト
  Future<Result<void>> sendAssignmentUpdate(
    List<Map<String, dynamic>> assignments,
  ) async {
    if (!isIOSPlatform) {
      return Result.error(
        Exception('WatchOS Connectivity is only available on iOS'),
      );
    }

    return updateApplicationContext({
      'assignments': assignments,
      'lastUpdate': DateTime.now().millisecondsSinceEpoch,
    });
  }

  /// ヘルパーメソッド: Watch向けの通知データを送信
  ///
  /// [title] 通知タイトル
  /// [body] 通知本文
  /// [type] 通知タイプ
  Future<Result<UserInfoTransfer?>> sendNotificationToWatch({
    required String title,
    required String body,
    String type = 'general',
  }) async {
    if (!isIOSPlatform) {
      return Result.error(
        Exception('WatchOS Connectivity is only available on iOS'),
      );
    }

    return transferUserInfo({
      'type': 'notification',
      'title': title,
      'body': body,
      'notificationType': type,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
  }
}
