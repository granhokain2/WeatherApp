//
//  InterviewAppApp.swift
//  InterviewApp
//
//  Created by Rafael Martins on 13/01/26.
//

import SwiftUI
import SwiftData

@main
struct InterviewAppApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            WeatherView()
        }
        .modelContainer(sharedModelContainer)
    }
}
