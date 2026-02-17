//
//  FavoritesViewModel.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 16.02.2026.
//

import Foundation
import Combine
import SwiftData

@MainActor
final class FavoritesViewModel: ObservableObject {
    @Published var items: [CatalogItem] = []
    @Published var searchText: String = ""
    @Published var filteredItems: [CatalogItem] = []

    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchFavorites()
    }

    func updateFilteredItems() {
        guard !searchText.isEmpty else {
            filteredItems = items
            return
        }
        filteredItems = items.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    func fetchFavorites() {
        let descriptor = FetchDescriptor<CatalogItem>(
            predicate: #Predicate { $0.isFavorite == true },
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        items = (try? modelContext.fetch(descriptor)) ?? []
        updateFilteredItems()
    }

    func toggleFavorite(item: CatalogItem) {
        item.isFavorite.toggle()
        try? modelContext.save()
        fetchFavorites()
    }

    func deleteItem(item: CatalogItem) {
        modelContext.delete(item)
        try? modelContext.save()
        fetchFavorites()
    }
}
