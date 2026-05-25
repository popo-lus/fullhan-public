import Foundation
import SwiftUI

// 授業一覧画面のViewModel
class ClassListViewModel: ObservableObject {
  @Published var classes: [Class] = []
  @Published var isLoading: Bool = false
  @Published var isEmpty: Bool = false

  private let repository: DataRepositoryProtocol

  init(repository: DataRepositoryProtocol) {
    self.repository = repository
    setupDataBinding()
    loadInitialData()
  }

  /// 今日の授業を取得
  var todayClasses: [Class] {
    let today = Calendar.current.startOfDay(for: Date())
    let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: today)!

    return classes.filter { classItem in
      classItem.startDate >= today && classItem.startDate < tomorrow
    }.sorted { $0.startDate < $1.startDate }
  }

  /// 次の授業を取得
  var nextClass: Class? {
    let now = Date()
    let tomorrow = Calendar.current.startOfDay(
      for: Calendar.current.date(byAdding: .day, value: 1, to: now)!)

    return
      classes
      .filter { $0.startDate > now && $0.startDate < tomorrow }
      .sorted { $0.startDate < $1.startDate }
      .first
  }

  /// 明日の授業を取得
  var tomorrowClasses: [Class] {
    let tomorrow = Calendar.current.startOfDay(
      for: Calendar.current.date(byAdding: .day, value: 1, to: Date())!)
    let dayAfterTomorrow = Calendar.current.date(byAdding: .day, value: 1, to: tomorrow)!

    return classes.filter { classItem in
      classItem.startDate >= tomorrow && classItem.startDate < dayAfterTomorrow
    }.sorted { $0.startDate < $1.startDate }
  }

  // MARK: - Private Methods

  private func setupDataBinding() {
    repository.addClassesUpdateHandler { [weak self] classes in
      DispatchQueue.main.async {
        self?.classes = classes
        self?.isLoading = false
        self?.updateEmptyState()
      }
    }
  }

  private func loadInitialData() {
    classes = repository.getClasses()
    updateEmptyState()

    // ApplicationContextが空の場合、Flutter側にデータを要求
    if repository.isApplicationContextEmpty() {
      _ = repository.requestDataFromFlutter()
    }
  }

  private func updateEmptyState() {
    isEmpty = classes.isEmpty
  }
}
