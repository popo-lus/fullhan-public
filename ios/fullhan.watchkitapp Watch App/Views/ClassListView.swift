import SwiftUI

struct ClassListView: View {
  @StateObject private var viewModel: ClassListViewModel

  init(repository: DataRepositoryProtocol) {
    self._viewModel = StateObject(wrappedValue: ClassListViewModel(repository: repository))
  }

  var body: some View {
    Group {
      if viewModel.isEmpty {
        EmptyStateView(
          systemImage: "calendar.badge.exclamationmark",
          title: "授業データなし",
          message: "iPhoneアプリから授業データを同期してください"
        )
      } else {
        List {
          // 次の授業
          if let nextClass = viewModel.nextClass {
            Section("次の授業") {
              ClassRowView(classItem: nextClass, status: .next)
            }
          }
          // 今日の授業セクション
          if !viewModel.todayClasses.isEmpty {
            Section("今日の授業") {
              ForEach(viewModel.todayClasses) { classItem in
                ClassRowView(classItem: classItem, status: .today)
              }
            }
          }
          // 明日の授業
          if !viewModel.tomorrowClasses.isEmpty {
            Section("明日の授業") {
              ForEach(viewModel.tomorrowClasses) { classItem in
                ClassRowView(classItem: classItem, status: .tomorrow)
              }
            }
          }
        }
      }
    }
    .navigationTitle("授業")
  }
}

// 授業の状態
private enum ClassStatus {
  case today
  case next
  case tomorrow

  var color: Color {
    switch self {
    case .today: return .orange
    case .next: return .green
    case .tomorrow: return .blue
    }
  }

  var badgeText: String? {
    switch self {
    case .today: return "今日"
    case .next: return "次"
    case .tomorrow: return "明日"
    }
  }
}

// 授業の行を表示するView
private struct ClassRowView: View {
  let classItem: Class
  let status: ClassStatus

  var body: some View {
    VStack(alignment: .leading, spacing: 2) {
      HStack {
        Text(classItem.summary)
          .font(.headline)
          .lineLimit(2)

        Spacer()

        if let badgeText = status.badgeText {
          Text(badgeText)
            .font(.caption2)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(status.color)
            .foregroundColor(.white)
            .cornerRadius(4)
        }
      }.padding(.vertical, 2)

      Text(
        "\(classItem.classPeriod)限: \(classItem.startDate, style: .time) - \(classItem.endDate, style: .time)"
      )
      .font(.caption)
      .foregroundColor(.secondary)

      if let location = classItem.location, !location.isEmpty {
        Text(location)
          .font(.subheadline)
          .foregroundColor(.secondary)
      } else {
        Text("場所未設定")
          .font(.subheadline)
          .foregroundColor(.secondary)
      }
    }
    .padding(.vertical, 2)
  }
}

// 空の状態を表示するView
private struct EmptyStateView: View {
  let systemImage: String
  let title: String
  let message: String

  var body: some View {
    VStack(spacing: 12) {
      Image(systemName: systemImage)
        .font(.system(size: 30))
        .foregroundColor(.secondary)

      Text(title)
        .font(.headline)
        .foregroundColor(.secondary)

      Text(message)
        .font(.caption)
        .foregroundColor(.secondary)
        .multilineTextAlignment(.center)
        .padding(.horizontal)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}
