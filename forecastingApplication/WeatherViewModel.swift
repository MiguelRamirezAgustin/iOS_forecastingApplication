//
//  WeatherViewModel.swift
//  forecastingApplication
//
//  Created by Miguel Ramirez Agustin on 25/05/26.
//

import Foundation

// Este archivo vive en la carpeta ViewModels
class WeatherViewModel: ObservableObject {
        @Published var temperature = ""
        @Published var cityName = ""
        @Published var description = ""
        @Published var isLoading = false
        @Published var errorMessage = ""
        @Published var tempMinMax = ""
        @Published var cloudiness = ""
        
        private let service = WeatherService()
        
        func getWeather(city: String) {
            
            isLoading = true
            
            service.fetchWeather(city: city) { [weak self] result in
                
                DispatchQueue.main.async {
                    
                    self?.isLoading = false
                    
                    switch result {
    
case .success(let weather):
          self?.cityName = weather.name
          let min = Int(weather.main.temp_min)
          let max = Int(weather.main.temp_max)
          self?.tempMinMax = "Min: \(min)° • Max: \(max)°"
          self?.temperature = "\(weather.main.temp) °C"
          self?.cloudiness = "\(weather.clouds.all)%"
          self?.description = weather.weather.first?.description ?? ""
          print("LogService  \(weather)")
      case .failure(let error):
                        print("LogService  \(error)")
          self?.errorMessage =
          error.localizedDescription
      }
  }
}
}
}

