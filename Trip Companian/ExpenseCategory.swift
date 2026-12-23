//
//  ExpenseCategory.swift
//  Trip Companian
//
//  Created by Patel Smit on 22/12/26.
//

import Foundation

enum ExpenseCategory:String,Identifiable, CaseIterable,Codable{
    
    case food = "food"
    case transport = "transport"
    case stay = "stay"
    case shopping = "shopping"
    case other = "other"
    
    var id : String{rawValue}
}
