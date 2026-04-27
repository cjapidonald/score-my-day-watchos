import SwiftUI

@main
struct ScoreMyDayWatchApp: App {
    @StateObject private var env = WatchAppEnvironment()

    var body: some Scene {
        WindowGroup {
            WatchRootView()
                .environmentObject(env)
        }
    }
}
