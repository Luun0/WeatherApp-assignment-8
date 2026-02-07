import Foundation

struct FavoriteCity: Identifiable, Codable, Equatable {
    var id: String
    var title: String        // city name
    var note: String
    var createdAt: TimeInterval
    var createdBy: String    // uid

    init(id: String = UUID().uuidString,
         title: String,
         note: String = "",
         createdAt: TimeInterval = Date().timeIntervalSince1970,
         createdBy: String) {
        self.id = id
        self.title = title
        self.note = note
        self.createdAt = createdAt
        self.createdBy = createdBy
    }

    var asDict: [String: Any] {
        [
            "id": id,
            "title": title,
            "note": note,
            "createdAt": createdAt,
            "createdBy": createdBy
        ]
    }

    static func fromDict(_ dict: [String: Any]) -> FavoriteCity? {
        guard
            let id = dict["id"] as? String,
            let title = dict["title"] as? String,
            let note = dict["note"] as? String,
            let createdAt = dict["createdAt"] as? TimeInterval,
            let createdBy = dict["createdBy"] as? String
        else { return nil }

        return FavoriteCity(id: id, title: title, note: note, createdAt: createdAt, createdBy: createdBy)
    }
}
