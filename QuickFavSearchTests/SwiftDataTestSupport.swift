//
//  SwiftDataTestSupport.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 17.02.2026.
//

import Foundation
import SwiftData
@testable import QuickFavSearch

enum SwiftDataTestSupport {
    static func makeInMemoryContainer() throws -> ModelContainer {
        let schema = Schema([CatalogItem.self])
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(for: schema, configurations: config)
    }

    static func makeContext() throws -> ModelContext {
        let container = try makeInMemoryContainer()
        return ModelContext(container)
    }

    @MainActor
    static func seed(_ titles: [String], favorites: Set<String> = [], context: ModelContext) throws {
        for t in titles {
            let item = CatalogItem(title: t, isFavorite: favorites.contains(t))
            context.insert(item)
        }
        try context.save()
    }
}
