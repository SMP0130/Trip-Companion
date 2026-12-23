//
//  SplashScreen.swift
//  Trip Companian
//
//  Created by Patel Smit on 23/12/26.
//

import SwiftUI


struct SplashView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.20, green: 0.65, blue: 0.90),   // bright sky
                    Color(red: 0.25, green: 0.35, blue: 0.80),   // blue
                    Color(red: 0.12, green: 0.18, blue: 0.38)    // deep blue (your sheet colour)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 16) {
                Image("SplashLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 180)
                
                Text("Trip Companion")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                Text("Plan · Weather · Spend")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.7))
            }
        }
    }
}
