//
//  HomeView.swift
//  forecastingApplication
//
//  Created by Miguel Ramirez Agustin on 27/04/26.
//

import SwiftUI

struct HomeView: View {
    let options = ["Apple", "Google", "Amazon", "Facebook", "Instagram"]
    @State private var selectedOption = "Seleccionar Estado"
    
    var body: some View {
        VStack(spacing: 20) {
            Menu {
                ForEach(options, id: \.self) { option in
                    Button(action: {
                        selectedOption = option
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
            
            
            HStack{
                Text("Opción seleccionada: \(selectedOption)")
                    .font(.headline)
                    .foregroundColor(.secondary)
                    .padding(.top, 20)
                    .foregroundColor(/*@START_MENU_TOKEN@*/.blue/*@END_MENU_TOKEN@*/)
                
            }.padding(.horizontal)
            Spacer()
        }
        .padding(.horizontal)
    }
}
