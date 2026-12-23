//
//  APIService.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import Foundation

struct APIService{
    
    
    func fetchWeather(latitude:Double,longitude: Double) async throws -> DailyWeather{
        var components = URLComponents(string: "https://api.open-meteo.com/v1/forecast")
        components?.queryItems = [URLQueryItem(name: "latitude", value: "\(latitude)"),
                                  URLQueryItem(name: "longitude", value: "\(longitude)"),
                                  URLQueryItem(name: "daily", value: "temperature_2m_max"),
                                  URLQueryItem(name: "daily", value: "temperature_2m_min"),
                                  URLQueryItem(name: "daily", value: "weather_code")]
        
        
        guard let url = components?.url else{
            throw URLError(.badURL)
        }
        
        let (data,response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,(200...299).contains(http.statusCode) else{
            throw URLError(.badServerResponse)
        }
        
        let decodedResponse = try JSONDecoder().decode(WeatherForcastModel.self, from: data)
        
        let results = decodedResponse.daily
        
        return results
        
        
        
    }
    func fetchCities(cityName : String) async throws -> [GeoResult] {
        
        var components = URLComponents(string: "https://geocoding-api.open-meteo.com/v1/search")
        components?.queryItems = [URLQueryItem(name: "name", value: cityName),URLQueryItem(name: "count", value: "5")]
        
        guard let url = components?.url else{
            throw URLError(.badURL)
        }
        
        let (data,response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else{
            throw URLError(.badServerResponse)
        }
        
        let decodedResponse  =  try JSONDecoder().decode(GeocodingModel.self, from: data)
        let results = decodedResponse.results
        
        return results ?? []

    }
    
    func fetchConvertedAmount(currency : Currency) async throws -> Double{
        
        guard let url = URL(string: "https://open.er-api.com/v6/latest/\(currency.rawValue)")else{
            throw URLError(.badURL)
        }
        
        let (data,response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,(200...299).contains(http.statusCode)else{
            throw URLError(.badServerResponse)
        }
        
        let decodedResponse = try JSONDecoder().decode(ExchangeRateModel.self, from: data)
        
        guard let rate = decodedResponse.rates["INR"] else{
            throw URLError(.cannotParseResponse)
        }
        
        return rate
        
    }
}
