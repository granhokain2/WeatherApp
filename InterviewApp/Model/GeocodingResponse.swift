//
//  GeocodingResponse.swift
//  InterviewApp
//
//  Created by Rafael Martins on 13/01/26.
//

struct GeocodingResponse: Decodable {
    let results: [GeocodingResult]?
}

struct GeocodingResult: Decodable {
    let name: String
    let latitude: Double
    let longitude: Double
}
