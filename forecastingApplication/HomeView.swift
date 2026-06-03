//
//  HomeView.swift
//  forecastingApplication
//
//  Created by Miguel Ramirez Agustin on 27/04/26.
//

import SwiftUI

struct HomeView: View {
    let options = ["Mexico", "Tehuacan", "Puebla", "Mazatlan", "Oaxaca", "Tlacotepec", "Santa Maria la alta"]
    @State private var selectedOption = "Seleccionar Estado"
    
    
    @StateObject private var viewModel = WeatherViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            Menu {
                ForEach(options, id: \.self) { option in
                    Button(action: {
                        selectedOption = option
                        viewModel.getWeather(city: option)
    
                    }) {
                        HStack {
                            Text(option)
                            if option == selectedOption {
                                Spacer()
                                Image(systemName: "checkmark")
                            }
                        }
                    }
                    // 3. Aplica color gris a las opciones no seleccionadas
                    .foregroundColor(option == selectedOption ? .primary : .gray)
                }
            }label: {
                HStack {
                    Text(selectedOption)
                        .font(.body)
                        .foregroundColor(.primary)
                    Spacer()
                    Image(systemName: "chevron.up")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding()
                .frame(width: 300, height: 50)
                .background(Color(.systemBackground))
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
            }
            // 2. Padding superior de 20 puntos para el selector
            .padding(.top, 20)
            
    
        .padding(.horizontal)
        VStack(spacing: 15) {
                        if viewModel.isLoading {
                            // Muestra una rueda de carga mientras el servicio responde
                            ProgressView("Buscando clima...")
                                .padding()
                        } else if !viewModel.errorMessage.isEmpty {
                            // Muestra el mensaje si ocurre un error en la petición
                            Text("❌ \(viewModel.errorMessage)")
                                .foregroundColor(.red)
                                .multilineTextAlignment(.center)
                                .padding()
                        } else if !viewModel.temperature.isEmpty {
                            // Muestra los datos del clima cuando la respuesta es exitosa
                            VStack(spacing: 8) {
                                Text(viewModel.cityName)
                                    .font(.title)
                                    .fontWeight(.bold)
                                
                                Text(viewModel.temperature)
                                    .font(.system(size: 54, weight: .semibold, design: .rounded))
                                    .foregroundColor(.blue)
                                
                                Text("☁️ Nubosidad: \(viewModel.cloudiness)")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                
                                if !viewModel.tempMinMax.isEmpty {
                                    Text(viewModel.tempMinMax)
                                        .font(.headline)
                                        .foregroundColor(.secondary)
                                }
                                
                                Text(viewModel.description.capitalized)
                                    .font(.title3)
                                    .foregroundColor(.secondary)
                            }
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(16)
                        }
                    }
                    .padding(.top, 30)
                    
                    Spacer()
                }
                .padding(.horizontal)
    }
}
