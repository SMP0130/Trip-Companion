//
//  OnboardingView.swift
//  Trip Companian
//
//  Created by Patel Smit on 23/12/26.
//

import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasOnBoarded") private var hasOnBoarded = false
    @State private var currentPage = 0
    
    
    
    var body: some View {
        
            ZStack{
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
                
                
                TabView(selection: $currentPage) {
                    OnboardingPage(symbol: "airplane.departure", title: "Plan your trips",
                                   subtitle: "Add destinations, dates and a budget").tag(0)
                    OnboardingPage(symbol: "cloud.sun.fill", title: "Know the weather",
                                   subtitle: "See the forecast for where you're going").tag(1)
                    OnboardingPage(symbol: "indianrupeesign.circle.fill", title: "Track spending in ₹",
                                   subtitle: "Log expenses in any currency, see them in rupees").tag(2)
                }
                .tabViewStyle(.page)
                .indexViewStyle(.page(backgroundDisplayMode: .always))
            }
        .safeAreaInset(edge: .bottom) {
            Button {
                if currentPage == 2 {
                    hasOnBoarded = true
                } else {
                    withAnimation { currentPage += 1 }
                }
            } label: {
                Text(currentPage == 2 ? "Get Started" : "Next")
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .bold()
                    .background(.white.opacity(0.8))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding()
            }
              
        }
    }
}

struct OnboardingPage : View{
    let symbol : String
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack(spacing: 20){
            Image(systemName: symbol)
                .font(.system(size: 90))
            Text(title)
                .font(.largeTitle)
                .bold()
                .foregroundStyle(.white)
            Text(subtitle)
                .foregroundStyle(.white.opacity(0.8))
                .multilineTextAlignment(.center)
        }
        
        
    }
    
    
}

#Preview {
    OnboardingView()
}
