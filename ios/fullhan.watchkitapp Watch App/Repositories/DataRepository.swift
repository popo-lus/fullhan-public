import Foundation
import WatchConnectivity

// データアクセス層のプロトコル
protocol DataRepositoryProtocol {
  func getClasses() -> [Class]
  func getAssignments() -> [Assignment]
  func getLastUpdated() -> Date?
  func addClassesUpdateHandler(_ handler: @escaping ([Class]) -> Void)
  func addAssignmentsUpdateHandler(_ handler: @escaping ([Assignment]) -> Void)
  func requestDataFromFlutter() -> Bool
  func isApplicationContextEmpty() -> Bool
}

// データリポジトリの実装
class DataRepository: NSObject, DataRepositoryProtocol, WCSessionDelegate, ObservableObject {
  private var classes: [Class] = []
  private var assignments: [Assignment] = []
  private var lastUpdated: Date?

  private var classesUpdateHandlers: [([Class]) -> Void] = []
  private var assignmentsUpdateHandlers: [([Assignment]) -> Void] = []

  override init() {
    super.init()
    setupWatchConnectivity()
    checkExistingApplicationContext()
  }

  // MARK: - DataRepositoryProtocol

  func getClasses() -> [Class] {
    return classes
  }

  func getAssignments() -> [Assignment] {
    return assignments
  }

  func getLastUpdated() -> Date? {
    return lastUpdated
  }

  func addClassesUpdateHandler(_ handler: @escaping ([Class]) -> Void) {
    classesUpdateHandlers.append(handler)
  }

  func addAssignmentsUpdateHandler(_ handler: @escaping ([Assignment]) -> Void) {
    assignmentsUpdateHandlers.append(handler)
  }

  func requestDataFromFlutter() -> Bool {
    // WCSessionが利用可能で、アクティブかつ到達可能であることを確認
    guard WCSession.isSupported() else {
      return false
    }

    let session = WCSession.default
    guard session.activationState == .activated else {
      return false
    }

    guard session.isReachable else {
      return false
    }

    // データ要求メッセージを送信
    let requestMessage: [String: Any] = [
      "type": "data_request",
      "timestamp": Date().timeIntervalSince1970,
    ]

    session.sendMessage(requestMessage) { response in
      // 応答処理
    } errorHandler: { error in
      // エラー処理
    }

    return true
  }

  func isApplicationContextEmpty() -> Bool {
    guard WCSession.isSupported() else {
      return true
    }

    let session = WCSession.default
    guard session.activationState == .activated else {
      return true
    }

    let applicationContext = session.receivedApplicationContext

    // ApplicationContextが空、またはclassesとassignmentsキーが存在しない場合は空とみなす
    let isEmpty =
      applicationContext.isEmpty
      || (applicationContext["classes"] == nil && applicationContext["assignments"] == nil)

    return isEmpty
  }

  // MARK: - Private Methods

  private func setupWatchConnectivity() {
    if WCSession.isSupported() {
      let session = WCSession.default
      session.delegate = self
      session.activate()
    }
  }

  private func checkExistingApplicationContext() {
    // WCSessionがアクティブになった後に既存のApplicationContextをチェック
    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
      let session = WCSession.default
      if session.activationState == .activated {
        let applicationContext = session.receivedApplicationContext

        if !applicationContext.isEmpty {
          self.processReceivedClasses(from: applicationContext)
          self.processReceivedAssignments(from: applicationContext)

          // Flutter側から送られてきたlastUpdateを使用
          if let lastUpdateValue = applicationContext["lastUpdate"] {
            if let lastUpdateTimestamp = lastUpdateValue as? TimeInterval {
              self.lastUpdated = Date(timeIntervalSince1970: lastUpdateTimestamp / 1000.0)
            } else if let lastUpdateString = lastUpdateValue as? String,
              let lastUpdateTimestamp = Double(lastUpdateString)
            {
              self.lastUpdated = Date(timeIntervalSince1970: lastUpdateTimestamp / 1000.0)
            } else {
              self.lastUpdated = Date()
            }
          } else {
            self.lastUpdated = Date()
          }
        }
      }
    }
  }

  private func notifyClassesUpdate() {
    DispatchQueue.main.async {
      self.classesUpdateHandlers.forEach { $0(self.classes) }
    }
  }

  private func notifyAssignmentsUpdate() {
    DispatchQueue.main.async {
      self.assignmentsUpdateHandlers.forEach { $0(self.assignments) }
    }
  }

  // MARK: - WCSessionDelegate

  func session(
    _ session: WCSession,
    activationDidCompleteWith activationState: WCSessionActivationState,
    error: Error?
  ) {
    // アクティベーション完了処理
  }

  func sessionReachabilityDidChange(_ session: WCSession) {
    // 到達可能性変更処理
  }

  func session(_ session: WCSession, didReceiveMessage message: [String: Any]) {
    // メッセージ受信処理
  }

  func session(
    _ session: WCSession, didReceiveMessage message: [String: Any],
    replyHandler: @escaping ([String: Any]) -> Void
  ) {
    replyHandler(["status": "received"])
  }

  func session(
    _ session: WCSession,
    didReceiveApplicationContext applicationContext: [String: Any]
  ) {
    DispatchQueue.main.async {
      self.processReceivedClasses(from: applicationContext)
      self.processReceivedAssignments(from: applicationContext)

      // Flutter側から送られてきたlastUpdateを使用
      if let lastUpdateValue = applicationContext["lastUpdate"] {
        if let lastUpdateTimestamp = lastUpdateValue as? TimeInterval {
          self.lastUpdated = Date(timeIntervalSince1970: lastUpdateTimestamp / 1000.0)
        } else if let lastUpdateString = lastUpdateValue as? String,
          let lastUpdateTimestamp = Double(lastUpdateString)
        {
          self.lastUpdated = Date(timeIntervalSince1970: lastUpdateTimestamp / 1000.0)
        } else {
          self.lastUpdated = Date()
        }
      } else {
        self.lastUpdated = Date()
      }
    }
  }

  private func processReceivedClasses(from context: [String: Any]) {
    guard let classesString = context["classes"] as? String else {
      return
    }

    guard let classesData = classesString.data(using: .utf8) else {
      return
    }

    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .formatted(.iso8601Full)

    do {
      let decodedClasses = try decoder.decode(Classes.self, from: classesData)
      self.classes = decodedClasses.items
      self.notifyClassesUpdate()
    } catch {
      // ISO8601の別フォーマットも試す
      decoder.dateDecodingStrategy = .iso8601
      do {
        let decodedClasses = try decoder.decode(Classes.self, from: classesData)
        self.classes = decodedClasses.items
        self.notifyClassesUpdate()
      } catch {
        // エラー処理（ログなし）
      }
    }
  }

  private func processReceivedAssignments(from context: [String: Any]) {
    guard let assignmentsString = context["assignments"] as? String else {
      return
    }

    guard let assignmentsData = assignmentsString.data(using: .utf8) else {
      return
    }

    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .formatted(.iso8601Full)

    do {
      let decodedAssignments = try decoder.decode(Assignments.self, from: assignmentsData)
      self.assignments = decodedAssignments.items
      self.notifyAssignmentsUpdate()
    } catch {
      // ISO8601の別フォーマットも試す
      decoder.dateDecodingStrategy = .iso8601
      do {
        let decodedAssignments = try decoder.decode(Assignments.self, from: assignmentsData)
        self.assignments = decodedAssignments.items
        self.notifyAssignmentsUpdate()
      } catch {
        // エラー処理（ログなし）
      }
    }
  }
}
