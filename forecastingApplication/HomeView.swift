//
//  HomeView.swift
//  forecastingApplication
//
//  Created by Miguel Ramirez Agustin on 27/04/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                Text("Home")
                    .font(.title)

                NavigationLink("siguiente") {
                    DetailForecastingView()
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .navigationTitle("Inicio")
        }
    }
}
