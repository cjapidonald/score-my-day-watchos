import SwiftUI

struct WatchRootView: View {
    @EnvironmentObject private var env: WatchAppEnvironment

    var body: some View {
        NavigationStack {
            DeedsListView()
                .navigationTitle("Deeds")
        }
        .task {
            await env.loadDeeds()
        }
    }
}
