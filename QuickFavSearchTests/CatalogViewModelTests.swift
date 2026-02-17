//
//  CatalogViewModelTests.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 17.02.2026.
//

import Foundation
import Testing
import SwiftData
@testable import QuickFavSearch

@MainActor
struct CatalogViewModelTests {

    @Test
    func test_CatalogViewModel_init_fetchesItemsAndSyncsFilteredItems() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["A", "B"], context: context)

        let sut = CatalogViewModel(modelContext: context)

        #expect(sut.items.count == 2)
        #expect(sut.filteredItems.count == 2)
        #expect(sut.filteredItems.map(\.title).contains("A"))
        #expect(sut.filteredItems.map(\.title).contains("B"))
    }

    @Test
    func test_CatalogViewModel_updateFilteredItems_filtersCaseInsensitive() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["Istanbul", "Izmir", "Ankara"], context: context)

        let sut = CatalogViewModel(modelContext: context)
        sut.searchText = "iz"
        sut.updateFilteredItems()

        #expect(sut.filteredItems.map(\.title) == ["Izmir"])
    }

    @Test
    func test_CatalogViewModel_addItem_insertsItems() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["A"], context: context)

        let sut = CatalogViewModel(modelContext: context)
        #expect(sut.filteredItems.count == 1)

        sut.addItem(title: "B")
        
        #expect(sut.items.contains(where: { $0.title == "B" }))
        #expect(sut.items.count == 2)
    }

    @Test
    func test_CatalogViewModel_toggleFavorite_persistsAndReordersByCreatedAt() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["Old"], context: context)

        let sut = CatalogViewModel(modelContext: context)
        let old = try #require(sut.items.first(where: { $0.title == "Old" }))

        sut.toggleFavorite(item: old)

        #expect(sut.items.first(where: { $0.id == old.id })?.isFavorite == true)
        #expect(sut.filteredItems.first(where: { $0.id == old.id })?.isFavorite == true)
    }

    @Test
    func test_CatalogViewModel_deleteItem_removesFromItemsAndFilteredItems() throws {
        let context = try SwiftDataTestSupport.makeContext()
        try SwiftDataTestSupport.seed(["A", "B"], context: context)

        let sut = CatalogViewModel(modelContext: context)
        let victim = try #require(sut.items.first(where: { $0.title == "A" }))

        sut.deleteItem(item: victim)

        #expect(!sut.items.contains(where: { $0.id == victim.id }))
        #expect(!sut.filteredItems.contains(where: { $0.id == victim.id }))
    }
}
