//
//  ContentView.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .task {
            do {
                let service = APIService()
                let dubai = try await service.fetchWeather(latitude: 13.41, longitude: 52.52)
                print("Dubai:", dubai.time)
                

                let nonsense = try await service.fetchCities(cityName: "xqzw")
                print("Nonsense count:", nonsense.count)
            } catch {
                print("Error:", error)
            }
        }
    }
}

#Preview {
    ContentView()
}
