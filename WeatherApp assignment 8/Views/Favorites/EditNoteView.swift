import SwiftUI

struct EditNoteView: View {
    let item: FavoriteCity
    let onSave: (String) -> Void

    @State private var note: String

    init(item: FavoriteCity, onSave: @escaping (String) -> Void) {
        self.item = item
        self.onSave = onSave
        _note = State(initialValue: item.note)
    }

    var body: some View {
        Form {
            Section("City") {
                Text(item.title)
            }

            Section("Note") {
                TextField("e.g., Best season, bring umbrella...", text: $note, axis: .vertical)
                    .lineLimit(3...6)
            }

            Button("Save") {
                onSave(note)
            }
        }
        .navigationTitle("Edit note")
    }
}
