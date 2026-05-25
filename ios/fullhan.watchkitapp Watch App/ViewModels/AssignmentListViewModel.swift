import Foundation
import SwiftUI

// 課題一覧画面のViewModel
class AssignmentListViewModel: ObservableObject {
  @Published var assignments: [Assignment] = []
  @Published var isLoading: Bool = false
  @Published var isEmpty: Bool = false

  private let repository: DataRepositoryProtocol

  init(repository: DataRepositoryProtocol) {
    self.repository = repository
    setupDataBinding()
    loadInitialData()
  }

  /// 期限でソートされた課題を取得
  var sortedAssignments: [Assignment] {
    return assignments.sorted { $0.date < $1.date }
  }

  /// 今日が期限の課題を取得
  var todayAssignments: [Assignment] {
    let today = Calendar.current.startOfDay(for: Date())
    let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: today)!

    return
      assignments
      .filter { $0.date >= today && $0.date < tomorrow }
      .sorted { $0.date < $1.date }
  }

  /// 明日が期限の課題を取得
  var tomorrowAssignments: [Assignment] {
    let tomorrow = Calendar.current.startOfDay(
      for: Calendar.current.date(byAdding: .day, value: 1, to: Date())!)
    let dayAfterTomorrow = Calendar.current.date(byAdding: .day, value: 1, to: tomorrow)!

    return
      assignments
      .filter { $0.date >= tomorrow && $0.date < dayAfterTomorrow }
      .sorted { $0.date < $1.date }
  }

  // MARK: - Private Methods

  private func setupDataBinding() {
    repository.addAssignmentsUpdateHandler { [weak self] assignments in
      DispatchQueue.main.async {
        self?.assignments = assignments
        self?.isLoading = false
        self?.updateEmptyState()
      }
    }
  }

  private func loadInitialData() {
    assignments = repository.getAssignments()
    updateEmptyState()

    // ApplicationContextが空の場合、Flutter側にデータを要求
    if repository.isApplicationContextEmpty() {
      _ = repository.requestDataFromFlutter()
    }
  }

  private func updateEmptyState() {
    isEmpty = assignments.isEmpty
  }
}
