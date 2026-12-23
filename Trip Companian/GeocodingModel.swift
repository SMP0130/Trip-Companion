//
//  GeocodingModel.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import Foundation

struct GeocodingModel: Decodable{
    
    let results : [GeoResult]?

}

struct GeoResult: Decodable, Identifiable{
    
    let id : Int
    let name : String
    let latitude : Double
    let longitude : Double
    let country : String
    let admin1: String?
    
}
