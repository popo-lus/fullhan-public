//
//  ContentView.swift
//  fullhan.watchkitapp Watch App
//
//  Created by Kota Lupisys on 2025/07/24.
//

import SwiftUI

struct ContentView: View {
  @StateObject private var viewModel: ContentViewModel
  private let repository: DataRepositoryProtocol

  init(repository: DataRepositoryProtocol) {
    self.repository = repository
    self._viewModel = StateObject(wrappedValue: ContentViewModel(repository: repository))
  }

  var body: some View {
    NavigationView {
      List {
        // ナビゲーションセクション
        Section {
          NavigationLink(destination: ClassListView(repository: repository)) {
            HStack {
              Image(systemName: "calendar.circle")
                .foregroundColor(.blue)
              Text("授業一覧")
            }
          }

          NavigationLink(destination: AssignmentListView(repository: repository)) {
            HStack {
              Image(systemName: "document.circle")
                .foregroundColor(.orange)
              Text("課題一覧")
            }
          }
        }

        // 接続状態セクション
        Section {
          Button(action: {
            viewModel.refreshAllData()
          }) {
            VStack(alignment: .leading, spacing: 4) {
              HStack {
                Circle()
                  .fill(connectionStatusColor)
                  .frame(width: 8, height: 8)
                Text(viewModel.connectionStatus)
                  .font(.caption)
                  .foregroundColor(.primary)
                Spacer()
                Image(systemName: "arrow.clockwise")
                  .font(.caption)
                  .foregroundColor(.secondary)
              }
              if let lastUpdate = viewModel.lastUpdateTime {
                Text("最終更新: \(lastUpdate, style: .relative)前")
                  .font(.caption2)
                  .foregroundColor(.secondary)
              } else {
                Text("データなし")
                  .font(.caption2)
                  .foregroundColor(.orange)
              }
            }
          }
          .buttonStyle(PlainButtonStyle())
        }
      }
      .navigationTitle("フル阪")
      .onAppear {
        viewModel.checkDataStatus()
      }
      .overlay {
        if viewModel.isDataLoading {
          ProgressView("データ更新中...")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black.opacity(0.3))
        }
      }
    }
  }

  private var connectionStatusColor: Color {
    switch viewModel.connectionStatus {
    case "接続中":
      return .green
    case "iPhone未接続":
      return .orange
    default:
      return .red
    }
  }
}

#Preview {
  ContentView(repository: DataRepository())
}
