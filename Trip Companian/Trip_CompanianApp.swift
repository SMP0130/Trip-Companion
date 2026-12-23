//
//  Trip_CompanianApp.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import SwiftUI
import SwiftData

@main
struct Trip_CompanianApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: Trip.self)
        
    }
}
