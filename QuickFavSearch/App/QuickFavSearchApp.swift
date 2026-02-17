//
//  QuickFavSearchApp.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 16.02.2026.
//

import SwiftUI
import SwiftData

@main
struct QuickFavSearchApp: App {
    var body: some Scene {
        WindowGroup {
            AppRootView()
        }
        .modelContainer(modelContainer)
    }
    
    var modelContainer: ModelContainer = {
        let schema = Schema([
            CatalogItem.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
}
