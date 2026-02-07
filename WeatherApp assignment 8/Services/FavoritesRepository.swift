import Foundation
import FirebaseDatabase

final class FavoritesRepository {
    private let root = Database.database().reference()
    private var handle: DatabaseHandle?

    private func userRef(uid: String) -> DatabaseReference {
        root.child("favorites").child(uid)
    }

    func observe(uid: String, onChange: @escaping ([FavoriteCity]) -> Void) {
        stop(uid: uid)

        let ref = userRef(uid: uid)
        handle = ref.observe(.value) { snapshot in
            var items: [FavoriteCity] = []

            for child in snapshot.children {
                guard
                    let snap = child as? DataSnapshot,
                    let dict = snap.value as? [String: Any],
                    let model = FavoriteCity.fromDict(dict)
                else { continue }
                items.append(model)
            }

            items.sort { $0.createdAt > $1.createdAt }
            onChange(items)
        }
    }

    func stop(uid: String) {
        guard let handle else { return }
        userRef(uid: uid).removeObserver(withHandle: handle)
        self.handle = nil
    }

    func add(uid: String, cityName: String) {
        let city = FavoriteCity(title: cityName, createdBy: uid)
        userRef(uid: uid).child(city.id).setValue(city.asDict)
    }

    func updateNote(uid: String, id: String, note: String) {
        userRef(uid: uid).child(id).child("note").setValue(note)
    }

    func delete(uid: String, id: String) {
        userRef(uid: uid).child(id).removeValue()
    }
}
