//
//  WeatherForcastModel.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import Foundation

struct WeatherForcastModel: Decodable{
    
    let daily : DailyWeather
}

struct DailyWeather: Decodable{
    
    let time : [String]
    let temperature2mMax : [Double]
    let temperature2mMin : [Double]
    let weatherCode : [Int]

    enum CodingKeys : String, CodingKey{
        
        case time
        case temperature2mMax = "temperature_2m_max"
        case temperature2mMin = "temperature_2m_min"
        case weatherCode = "weather_code"
    }
}

struct DayForecast: Identifiable{
    
    var id = UUID()
    let date : Date
    let maxTemp : Double
    let minTemp : Double
    let code : Int
    var condition : WeatherCondition{
        WeatherCondition(code: code)
    }
}

extension DailyWeather{
    
    var days: [DayForecast]{
        var result = [DayForecast]()
        for i in time.indices{
            let dayForecast = DayForecast(date: (try? Date(time[i],strategy: .iso8601.year().month().day())) ?? .now,
                                          maxTemp: temperature2mMax[i],
                                          minTemp: temperature2mMin[i],
                                          code: weatherCode[i])
            result.append(dayForecast)
        }
        return result
    }
}

enum WeatherCondition {
    case clear, partlyCloudy, fog, drizzle, rain, snow, thunderstorm, unknown

    /// Turns the WMO number from the API into a case
    init(code: Int) {
        switch code {
        case 0:                  self = .clear
        case 1...3:              self = .partlyCloudy
        case 45, 48:             self = .fog
        case 51...57:            self = .drizzle
        case 61...67, 80...82:   self = .rain
        case 71...77, 85, 86:    self = .snow
        case 95...99:            self = .thunderstorm
        default:                 self = .unknown
        }
    }

    var symbolName: String {
        switch self {
        case .clear:        "sun.max.fill"
        case .partlyCloudy: "cloud.sun.fill"
        case .fog:          "cloud.fog.fill"
        case .drizzle:      "cloud.drizzle.fill"
        case .rain:         "cloud.rain.fill"
        case .snow:         "cloud.snow.fill"
        case .thunderstorm: "cloud.bolt.rain.fill"
        case .unknown:      "questionmark.circle"
        }
    }
}
