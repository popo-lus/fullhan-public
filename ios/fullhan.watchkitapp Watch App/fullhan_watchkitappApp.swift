import SwiftUI

@main
struct fullhan_watchkitapp_Watch_AppApp: App {
    @StateObject private var dataRepository = DataRepository()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ContentView(repository: dataRepository)
        }
    }
}