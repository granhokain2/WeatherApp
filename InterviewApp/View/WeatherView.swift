//
//  WeatherView.swift
//  InterviewApp
//
//  Created by Rafael Martins on 13/01/26.
//

import SwiftUI

struct WeatherView: View {
    @StateObject private var viewModel = WeatherViewModel(service: WeatherService())
    
    var body: some View {
        VStack() {
            TextField("Search city", text: $viewModel.searchText)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
                .onChange(of: viewModel.searchText) {
                    viewModel.onSearchtextChanged($0)
                }
            
            content.frame(maxWidth: .infinity, maxHeight: .infinity)
            
            Spacer()
        }
        .padding()
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle:
            Text("")
        case .loading:
            EmptyView()
        case .success(let city):
            VStack(spacing: 8) {
                Text(city)
            }
        case .error(let message):
            Text(message)
        case .empty:
            VStack(spacing: 8) {
                Text("No results found !")
            }
        }
    }
}
