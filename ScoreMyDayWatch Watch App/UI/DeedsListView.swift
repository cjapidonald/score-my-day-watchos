import SwiftUI

struct DeedsListView: View {
    @EnvironmentObject private var env: WatchAppEnvironment

    var body: some View {
        Group {
            if env.deeds.isEmpty {
                emptyState
            } else {
                List {
                    ForEach(env.deeds) { deed in
                        DeedRowView(deed: deed) {
                            Task { await env.logTap(deed) }
                        }
                        .listRowBackground(Color.clear)
                        .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 0))
                    }
                }
                .listStyle(.carousel)
                .refreshable {
                    await env.loadDeeds()
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "iphone.gen3")
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(.secondary)
            Text("Open Score My Day on your iPhone to add deeds.")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 8)
            Button {
                Task { await env.loadDeeds() }
            } label: {
                Label("Refresh", systemImage: "arrow.clockwise")
                    .font(.caption.weight(.semibold))
            }
            .buttonStyle(.bordered)
            .padding(.top, 4)
        }
        .padding()
    }
}
