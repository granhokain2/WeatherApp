//
//  WeatherService.swift
//  InterviewApp
//
//  Created by Rafael Martins on 13/01/26.
//
import Foundation

protocol WeatherServiceProtocol {
    func fetchCity(name: String) async throws -> GeocodingResult?
}

class WeatherService: WeatherServiceProtocol {
    func fetchCity(name: String) async throws -> GeocodingResult? {
        let urlString = "https://geocoding-api.open-meteo.com/v1/search?name=\(name)"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(GeocodingResponse.self, from: data)
        
        guard let city = response.results?.first else {
            return nil
        }
        
        return city
    }
}
