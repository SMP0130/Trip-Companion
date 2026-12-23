//
//  TripModel.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import Foundation
import SwiftData


@Model
class Trip: Identifiable{
    
    @Relationship(deleteRule: .cascade, inverse: \ExpenseModel.trip)
    var expenses: [ExpenseModel] = []
    var id = UUID()
    var latitude : Double
    var longitude : Double
    var startDate : Date
    var endDate : Date
    var destination : String
    var budget : Double
    
    init(id: UUID = UUID(), latitude: Double, longitude: Double, startDate: Date, endDate: Date, destination: String, budget: Double) {
        self.id = id
        self.latitude = latitude
        self.longitude = longitude
        self.startDate = startDate
        self.endDate = endDate
        self.destination = destination
        self.budget = budget
    }

}

extension Trip {
    /// Sample trips for previews. A computed property, so each preview gets fresh objects.
    static var samples: [Trip] {
        let today = Date.now
        func day(_ offset: Int) -> Date {
            Calendar.current.date(byAdding: .day, value: offset, to: today)!
        }

        return [
            Trip(latitude: 25.2048, longitude: 55.2708,
                 startDate: day(20), endDate: day(25),
                 destination: "Dubai", budget: 60_000),
            Trip(latitude: 51.5072, longitude: -0.1276,
                 startDate: day(72), endDate: day(78),
                 destination: "London", budget: 120_000),
            Trip(latitude: 13.7563, longitude: 100.5018,
                 startDate: day(40), endDate: day(46),
                 destination: "Bangkok", budget: 45_000),
            Trip(latitude: 35.6762, longitude: 139.6503,
                 startDate: day(-30), endDate: day(-22),
                 destination: "Tokyo", budget: 150_000)   // a past trip, to test that state
        ]
    }
}


extension Trip {
    /// Days from today until the trip starts (negative once it has started)
    var daysUntil: Int {
        let cal = Calendar.current
        let today = cal.startOfDay(for: .now)
        let start = cal.startOfDay(for: startDate)
        return cal.dateComponents([.day], from: today, to: start).day ?? 0
    }

    /// Length of the trip, counting both the first and last day
    var durationDays: Int {
        let cal = Calendar.current
        let start = cal.startOfDay(for: startDate)
        let end = cal.startOfDay(for: endDate)
        return (cal.dateComponents([.day], from: start, to: end).day ?? 0) + 1
    }

    /// Ready-to-show text for the card
    var countdownText: String {
        if daysUntil > 1 { return "in \(daysUntil) days" }
        if daysUntil == 1 { return "tomorrow" }
        if daysUntil == 0 { return "today" }
        if .now <= endDate { return "ongoing" }
        return "ended"
    }
}

extension Trip {
    var totalSpent: Double {
        expenses.reduce(0) { $0 + $1.inrAmount }
    }

    var progress: Double {
        guard budget > 0 else { return 0 }
        return min(totalSpent / budget, 1)     // 0.0 to 1.0, never past full
    }

    var isOverBudget: Bool {
        totalSpent > budget
    }
}
