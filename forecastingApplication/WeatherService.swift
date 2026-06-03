//
//  WeatherService.swift
//  forecastingApplication
//
//  Created by Miguel Ramirez Agustin on 26/05/26.
//

import Foundation
import Alamofire

class WeatherService {
    
    func fetchWeather(
        city: String,
        completion: @escaping (Result<WeatherResponse, Error>) -> Void
    ) {
        
        let url =
        "https://api.openweathermap.org/data/2.5/weather?q=\(city),mx&appid=ee667072510bbfcde395fb8d80535829&units=metric"
        
        AF.request(url)
            .validate()
            .responseDecodable(of: WeatherResponse.self) { response in
                
                switch response.result {
                    
                case .success(let data):
                    completion(.success(data))
                    
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}
