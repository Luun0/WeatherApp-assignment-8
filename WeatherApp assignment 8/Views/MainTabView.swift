import SwiftUI

struct MainTabView: View {
    @EnvironmentObject private var auth: AuthManager

    var body: some View {
        TabView {
            WeatherView()
                .tabItem {
                    Label("Weather", systemImage: "cloud.sun")
                }

            FavoritesView(auth: auth)
                .tabItem {
                    Label("Favorites", systemImage: "star.fill")
                }
        }
    }
}
