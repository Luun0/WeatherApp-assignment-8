import SwiftUI

struct RootView: View {
    @StateObject private var auth = AuthManager()

    var body: some View {
        Group {
            if auth.uid != nil {
                MainTabView()
                    .environmentObject(auth)
            } else {
                VStack(spacing: 12) {
                    ProgressView()
                    Text("Signing in...")
                        .foregroundStyle(.secondary)
                }
                .task {
                    await auth.signInIfNeeded()
                }
            }
        }
        .alert("Auth error", isPresented: .constant(auth.lastError != nil)) {
            Button("OK") { auth.lastError = nil }
        } message: {
            Text(auth.lastError ?? "")
        }
    }
}
