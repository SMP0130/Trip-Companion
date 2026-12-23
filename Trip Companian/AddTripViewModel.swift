//
//  AddTripViewModel.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import Foundation

@MainActor
@Observable
final class AddTripViewModel{
    
    var searchText = ""
    var cities = [GeoResult]()
    var isLoading = false
    var errorMessage : String?
    
    func searchCity() async{
        guard searchText.count >= 2 else {
            cities = []
            return
        }
        errorMessage = nil
        isLoading = true
        
        defer{
            isLoading = false
        }
        
        do{
            let response = try await APIService().fetchCities(cityName: searchText)
            cities = response
        }catch{
            errorMessage = error.localizedDescription
        }
        
    }
    
    
    
    
    
    
}
