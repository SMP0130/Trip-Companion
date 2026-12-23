//
//  RootView.swift
//  Trip Companian
//
//  Created by Patel Smit on 23/12/26.
//

import SwiftUI

struct RootView: View {
    @AppStorage("hasOnBoarded") private var hasOnBoarded = false
    @State private var showSplash = true

    var body: some View {
        if showSplash {
            SplashView()
                .task {
                    try? await Task.sleep(for: .seconds(2))
                    withAnimation { showSplash = false }
                }
        } else if hasOnBoarded {
            TripListView()
        } else {
            OnboardingView()
        }
    }
}

#Preview {
    RootView()
}
