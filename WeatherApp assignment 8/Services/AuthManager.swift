import Foundation
import FirebaseAuth
import Combine   // ← ВОТ ЭТОГО У ТЕБЯ НЕ БЫЛО

@MainActor
final class AuthManager: ObservableObject {

    @Published var uid: String? = Auth.auth().currentUser?.uid
    @Published var lastError: String?

    func signInIfNeeded() async {
        if Auth.auth().currentUser != nil {
            uid = Auth.auth().currentUser?.uid
            return
        }

        do {
            let result = try await Auth.auth().signInAnonymously()
            uid = result.user.uid
        } catch {
            lastError = error.localizedDescription
        }
    }

    func signOut() {
        do {
            try Auth.auth().signOut()
            uid = nil
        } catch {
            lastError = error.localizedDescription
        }
    }
}
