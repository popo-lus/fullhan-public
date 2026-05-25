import SwiftUI

struct AssignmentListView: View {
  @StateObject private var viewModel: AssignmentListViewModel

  init(repository: DataRepositoryProtocol) {
    self._viewModel = StateObject(wrappedValue: AssignmentListViewModel(repository: repository))
  }

  var body: some View {
    Group {
      if viewModel.isEmpty {
        EmptyStateView(
          systemImage: "doc.text.below.ecg",
          title: "課題データなし",
          message: "iPhoneアプリから課題データを同期してください"
        )
      } else {
        List {
          // 今日が期限の課題
          if !viewModel.todayAssignments.isEmpty {
            Section("今日が期限") {
              ForEach(viewModel.todayAssignments) { assignment in
                AssignmentRowView(assignment: assignment, status: .today)
              }
            }
          }
          // 明日が期限の課題
          if !viewModel.tomorrowAssignments.isEmpty {
            Section("明日が期限") {
              ForEach(viewModel.tomorrowAssignments) { assignment in
                AssignmentRowView(assignment: assignment, status: .tomorrow)
              }
            }
          }
        }
      }
    }
    .navigationTitle("課題")
  }
}

// 課題の状態
private enum AssignmentStatus {
  case today
  case tomorrow

  var color: Color {
    switch self {
    case .today: return .orange
    case .tomorrow: return .blue
    }
  }

  var badgeText: String? {
    switch self {
    case .today: return "今日"
    case .tomorrow: return "明日"
    }
  }
}

// 課題の行を表示するView
private struct AssignmentRowView: View {
  let assignment: Assignment
  let status: AssignmentStatus

  var body: some View {
    VStack(alignment: .leading, spacing: 2) {
      HStack {
        Text(assignment.summary)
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

      if let description = assignment.description, !description.isEmpty {
        Text(description)
          .font(.subheadline)
          .foregroundColor(.secondary)
          .lineLimit(3)
      }

      HStack {
        Text("締切:")
          .font(.caption)
          .foregroundColor(.secondary)

        Text(assignment.date, style: .time)
          .font(.caption)
          .foregroundColor(.secondary)

        Spacer()

        Text("\(assignment.date, style: .relative)後")
          .font(.caption2)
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
