import Combine
import CoreData
import Foundation

@MainActor
final class WatchAppEnvironment: ObservableObject {
    @Published private(set) var deeds: [DeedCard] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var lastError: String?

    let persistence: PersistenceController
    let deedsRepository: DeedsRepository
    let entriesRepository: EntriesRepository
    let appPrefsRepository: AppPrefsRepository

    init(persistence: PersistenceController = .shared) {
        self.persistence = persistence
        self.deedsRepository = DeedsRepository(context: persistence.viewContext)
        self.entriesRepository = EntriesRepository(context: persistence.viewContext)
        self.appPrefsRepository = AppPrefsRepository(context: persistence.viewContext)
    }

    /// Loads non-archived deeds, sorted by sortOrder then createdAt.
    func loadDeeds() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let fetched = try deedsRepository.fetchAll(includeArchived: false)
            deeds = fetched.sorted { lhs, rhs in
                if lhs.sortOrder != rhs.sortOrder {
                    return lhs.sortOrder < rhs.sortOrder
                }
                return lhs.createdAt < rhs.createdAt
            }
            lastError = nil
        } catch {
            lastError = error.localizedDescription
        }
    }

    /// Logs a single tap (+1 amount unit) for the given deed and triggers haptic feedback.
    func logTap(_ deed: DeedCard) async {
        WatchHaptics.tap()

        let request = EntryCreationRequest(
            deedId: deed.id,
            timestamp: Date(),
            amount: 1,
            note: nil
        )

        do {
            let prefs = try appPrefsRepository.fetch()
            let result = try entriesRepository.logEntry(request, cutoffHour: Int(prefs.dayCutoffHour))
            if result.wasCapped {
                WatchHaptics.failure()
            } else {
                WatchHaptics.success()
            }
            lastError = nil
        } catch {
            lastError = error.localizedDescription
            WatchHaptics.failure()
        }
    }
}
