import Foundation
import Combine
@MainActor
final class FavoritesViewModel: ObservableObject {
    @Published var items: [FavoriteCity] = []
    @Published var newCity: String = ""
    @Published var errorText: String?

    private let repo = FavoritesRepository()
    private let auth: AuthManager

    init(auth: AuthManager) {
        self.auth = auth
    }

    func start() {
        guard let uid = auth.uid else { return }
        repo.observe(uid: uid) { [weak self] list in
            self?.items = list
        }
    }

    func stop() {
        guard let uid = auth.uid else { return }
        repo.stop(uid: uid)
    }

    func addCity() {
        guard let uid = auth.uid else { return }

        let trimmed = newCity.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            errorText = "City name can't be empty."
            return
        }

        repo.add(uid: uid, cityName: trimmed)
        newCity = ""
    }

    func updateNote(id: String, note: String) {
        guard let uid = auth.uid else { return }
        repo.updateNote(uid: uid, id: id, note: note)
    }

    func delete(at offsets: IndexSet) {
        guard let uid = auth.uid else { return }
        for i in offsets {
            repo.delete(uid: uid, id: items[i].id)
        }
    }
}
