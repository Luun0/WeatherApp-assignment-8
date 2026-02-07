import SwiftUI

struct WeatherView: View {
    @State private var city: String = ""
    @State private var temperature: String = "--"
    @State private var isLoading = false
    @State private var errorText: String?

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {

                TextField("Enter city (e.g. Almaty)", text: $city)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)

                Button {
                    loadWeather()
                } label: {
                    if isLoading {
                        ProgressView()
                    } else {
                        Text("Get weather")
                            .frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)

                Text("🌡 Temperature: \(temperature)")
                    .font(.title2)

                if let errorText {
                    Text(errorText)
                        .foregroundColor(.red)
                }

                Spacer()
            }
            .padding(.top)
            .navigationTitle("Weather")
        }
    }

    func loadWeather() {
        guard !city.isEmpty else {
            errorText = "Enter city name"
            return
        }

        errorText = nil
        isLoading = true

        // 🔹 Заглушка (без API, чтобы работало 100%)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            temperature = "\(Int.random(in: -25...35)) °C"
            isLoading = false
        }
    }
}
