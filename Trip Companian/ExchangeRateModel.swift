//
//  Expense.swift
//  Trip Companian
//
//  Created by Patel Smit on 22/12/26.
//

import Foundation

struct ExchangeRateModel: Decodable{
    
    let rates : [String:Double]
    
}

enum Currency: String, Codable, CaseIterable, Identifiable {
    case usd = "USD"
    case eur = "EUR"
    case gbp = "GBP"
    case aed = "AED"
    case sgd = "SGD"
    case thb = "THB"
    case jpy = "JPY"
    case myr = "MYR"
    case idr = "IDR"
    case aud = "AUD"
    case cad = "CAD"
    case chf = "CHF"
    case lkr = "LKR"
    case npr = "NPR"
    case inr = "INR"

    var id: String { rawValue }
}
