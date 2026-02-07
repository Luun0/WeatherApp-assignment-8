import SwiftUI

struct FavoritesView: View {
    @ObservedObject var auth: AuthManager
    @StateObject private var vm: FavoritesViewModel

    init(auth: AuthManager) {
        self.auth = auth
        _vm = StateObject(wrappedValue: FavoritesViewModel(auth: auth))
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 12) {
                HStack {
                    TextField("Add city (e.g., Almaty)", text: $vm.newCity)
                        .textFieldStyle(.roundedBorder)

                    Button("Add") { vm.addCity() }
                }
                .padding(.horizontal)

                List {
                    ForEach(vm.items) { item in
                        NavigationLink {
                            EditNoteView(item: item) { newNote in
                                vm.updateNote(id: item.id, note: newNote)
                            }
                        } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.title).font(.headline)
                                if !item.note.isEmpty {
                                    Text(item.note)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                    .onDelete(perform: vm.delete)
                }
            }
            .navigationTitle("Favorites")
        }
        .onAppear { vm.start() }
        .onDisappear { vm.stop() }
        .alert("Error", isPresented: .constant(vm.errorText != nil)) {
            Button("OK") { vm.errorText = nil }
        } message: {
            Text(vm.errorText ?? "")
        }
    }
}
