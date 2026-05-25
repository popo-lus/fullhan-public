import Foundation
import SwiftUI
import WatchConnectivity

// メイン画面のViewModel
class ContentViewModel: ObservableObject {
  @Published var isDataLoading: Bool = false
  @Published var connectionStatus: String = "未接続"
  @Published var lastUpdateTime: Date?

  private let repository: DataRepositoryProtocol

  init(repository: DataRepositoryProtocol) {
    self.repository = repository
    setupConnectionStatusMonitoring()
    setupDataMonitoring()
  }

  /// アプリの起動時やフォアグラウンド復帰時にデータ状態を確認
  func checkDataStatus() {
    updateConnectionStatus()
    updateLastUpdateTime()

    requestDataFromFlutterIfNeeded()
  }

  /// データの手動更新（タップ更新用）
  func refreshAllData() {
    isDataLoading = true
    updateConnectionStatus()

    if WCSession.default.isReachable {
      requestDataFromFlutterWithLoading()
    } else {
      isDataLoading = false
    }
  }

  // MARK: - Private Methods

  private func setupConnectionStatusMonitoring() {
    // 定期的に接続状態を更新
    Timer.scheduledTimer(withTimeInterval: 5.0, repeats: true) { [weak self] _ in
      DispatchQueue.main.async {
        self?.updateConnectionStatus()
      }
    }

    // 初回の接続状態を更新
    updateConnectionStatus()
  }

  private func setupDataMonitoring() {
    // データの変更を監視
    repository.addClassesUpdateHandler { [weak self] _ in
      DispatchQueue.main.async {
        self?.updateLastUpdateTime()
        self?.isDataLoading = false  // データ更新時にローディング停止
      }
    }

    repository.addAssignmentsUpdateHandler { [weak self] _ in
      DispatchQueue.main.async {
        self?.updateLastUpdateTime()
        self?.isDataLoading = false  // データ更新時にローディング停止
      }
    }
  }

  private func updateConnectionStatus() {
    if WCSession.default.activationState == .activated {
      if WCSession.default.isReachable {
        connectionStatus = "接続中"
      } else {
        connectionStatus = "iPhone未接続"
      }
    } else {
      connectionStatus = "未接続"
    }
  }

  private func updateLastUpdateTime() {
    // リポジトリから最終更新時刻を取得
    if let repoLastUpdate = repository.getLastUpdated() {
      lastUpdateTime = repoLastUpdate
    } else {
      // データリポジトリからクラスや課題があるかチェック
      let hasClasses = !repository.getClasses().isEmpty
      let hasAssignments = !repository.getAssignments().isEmpty

      if hasClasses || hasAssignments {
        lastUpdateTime = Date()
      }
    }
  }

  /// ApplicationContextが空の場合、Flutter側にデータを要求する共通処理
  private func requestDataFromFlutterIfNeeded() {
    if repository.isApplicationContextEmpty() {
      _ = repository.requestDataFromFlutter()
    }
  }

  /// Flutter側にデータを要求し、ローディング状態を管理する処理
  private func requestDataFromFlutterWithLoading() {
    let requestSent = repository.requestDataFromFlutter()
    if requestSent {
      // 3秒後にローディングを停止（タイムアウト）
      DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
        self.isDataLoading = false
      }
    } else {
      isDataLoading = false
    }
  }
}
