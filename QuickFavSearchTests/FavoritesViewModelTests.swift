//
//  FavoritesViewModelTests.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 17.02.2026.
//

import Foundation
import Testing
import SwiftData
@testable import QuickFavSearch

@MainActor
struct FavoritesViewModelTests {

    @Test
    func test_FavoritesViewModel_init_fetchesOnlyFavorites() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["A", "B", "C"], favorites: ["B"], context: context)

        let sut = FavoritesViewModel(modelContext: context)

        #expect(sut.items.map(\.title) == ["B"])
        #expect(sut.filteredItems.map(\.title) == ["B"])
    }

    @Test
    func test_FavoritesViewModel_updateFilteredItems_filtersWithinFavorites() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["Alpha", "Beta", "Gamma"], favorites: ["Alpha", "Gamma"], context: context)

        let sut = FavoritesViewModel(modelContext: context)
        sut.searchText = "ga"
        sut.updateFilteredItems()

        #expect(sut.filteredItems.map(\.title) == ["Gamma"])
    }

    @Test
    func test_FavoritesViewModel_toggleFavorite_unfavoritesAndRemovesFromList() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["A"], favorites: ["A"], context: context)

        let sut = FavoritesViewModel(modelContext: context)
        let a = try #require(sut.items.first(where: { $0.title == "A" }))

        sut.toggleFavorite(item: a)

        #expect(!sut.items.contains(where: { $0.id == a.id }))
        #expect(!sut.filteredItems.contains(where: { $0.id == a.id }))

        let fetched = try context.fetch(FetchDescriptor<CatalogItem>())
        #expect(fetched.first?.isFavorite == false)
    }

    @Test
    func test_FavoritesViewModel_deleteItem_removesFromDBAndList() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["A"], favorites: ["A"], context: context)

        let sut = FavoritesViewModel(modelContext: context)
        let a = try #require(sut.items.first(where: { $0.title == "A" }))

        sut.deleteItem(item: a)

        #expect(sut.items.isEmpty)
        let fetched = try context.fetch(FetchDescriptor<CatalogItem>())
        #expect(fetched.isEmpty)
    }
}
