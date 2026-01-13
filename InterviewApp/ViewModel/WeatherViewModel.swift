//
//  WeatherViewModel.swift
//  InterviewApp
//
//  Created by Rafael Martins on 13/01/26.
//

import Foundation
import Combine

enum WeatherViewState {
    case idle
    case loading
    case success(city: String)
    case error(String)
    case empty
}

class WeatherViewModel: ObservableObject {
    
    @Published var searchText: String = ""
    @Published private(set) var state: WeatherViewState = .idle
    private let service: WeatherServiceProtocol
    private var searchTask: Task<Void, Never>?
    
    
    init(service: WeatherServiceProtocol) {
        self.service = service
    }
    
    func onSearchtextChanged(_ text: String) {
        searchTask?.cancel()
        
        guard !text.isEmpty else {
            state = .idle
            return
        }
        
        searchTask = .init {
            try? await  Task.sleep(nanoseconds: 500_000_000)
            await self.search(city: text)
        }
    }
    
    func search(city: String) async {
        state = .loading
        
        do {
            
            guard let location = try await service.fetchCity(name: city) else {
                state = .empty
                return
            }
            // Here I would add a variable to get the weather calling the fetchWeather function from the service, sending as parameter the latitude and longitude.
            
            state = .success(city: location.name)
            
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
