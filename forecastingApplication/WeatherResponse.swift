//
//  WeatherResponse.swift
//  forecastingApplication
//
//  Created by Miguel Ramirez Agustin on 25/05/26.
//

import Foundation

struct WeatherResponse: Decodable {
    let main: MainWeather
    let weather: [WeatherDescription]
    let name: String
    let clouds: CloudsClass
}

struct MainWeather: Decodable {
    let temp: Double
    let humidity: Int
    let temp_min: Double
    let temp_max: Double
}

struct WeatherDescription: Decodable {
    let id: Int
    let main: String
    let description: String
    let icon: String 
}

struct CloudsClass: Codable {
    let all: Int
}
