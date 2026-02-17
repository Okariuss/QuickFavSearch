//
//  CatalogViewModel.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 16.02.2026.
//

import Foundation
import Combine
import SwiftData

@MainActor
final class CatalogViewModel: ObservableObject {
    @Published var items: [CatalogItem] = []
    @Published var searchText: String = ""
    @Published var filteredItems: [CatalogItem] = []

    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchItems()
    }

    func updateFilteredItems() {
        guard !searchText.isEmpty else {
            filteredItems = items
            return
        }
        filteredItems = items.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    func fetchItems() {
        let descriptor = FetchDescriptor<CatalogItem>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        items = (try? modelContext.fetch(descriptor)) ?? []
        updateFilteredItems()
    }

    func addItem(title: String) {
        let newItem = CatalogItem(title: title)
        modelContext.insert(newItem)
        try? modelContext.save()
        items = (try? modelContext.fetch(FetchDescriptor<CatalogItem>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        ))) ?? []
    }

    func toggleFavorite(item: CatalogItem) {
        item.isFavorite.toggle()
        try? modelContext.save()
        fetchItems()
    }

    func deleteItem(item: CatalogItem) {
        modelContext.delete(item)
        try? modelContext.save()
        fetchItems()
    }
}
