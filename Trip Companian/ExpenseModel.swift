//
//  Expense.swift
//  Trip Companian
//
//  Created by Patel Smit on 23/12/26.
//

import Foundation
import SwiftData

@Model
final class ExpenseModel{
    
    var amount : Double
    var currency : Currency
    var inrAmount : Double
    var category : ExpenseCategory
    var date = Date.now
    var trip : Trip?
    
    init(amount: Double, currency: Currency, inrAmount: Double, category: ExpenseCategory, date: Date = .now) {
        self.amount = amount
        self.currency = currency
        self.inrAmount = inrAmount
        self.category = category
        self.date = date
    }
}

extension ExpenseModel {
    /// Sample expenses for previews (Dubai trip, amounts in AED).
    /// A computed property, so each preview gets fresh objects.
    static var samples: [ExpenseModel] {
        let today = Date.now
        func daysAgo(_ n: Int) -> Date {
            Calendar.current.date(byAdding: .day, value: -n, to: today)!
        }

        return [
            ExpenseModel(amount: 48,  currency: .aed, inrAmount: 1_105,  category: .food,      date: today),
            ExpenseModel(amount: 120, currency: .aed, inrAmount: 2_762,  category: .transport, date: today),
            ExpenseModel(amount: 650, currency: .aed, inrAmount: 14_963, category: .stay,      date: daysAgo(1)),
            ExpenseModel(amount: 230, currency: .aed, inrAmount: 5_295,  category: .shopping,  date: daysAgo(1)),
            ExpenseModel(amount: 35,  currency: .usd, inrAmount: 2_975,  category: .other,     date: daysAgo(2))
        ]
    }
}
