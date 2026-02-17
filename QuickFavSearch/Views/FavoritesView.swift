//
//  FavoritesView.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 16.02.2026.
//

import SwiftUI
import SwiftData

struct FavoritesView: View {
    @Environment(\.modelContext) private var modelContext

    @StateObject private var viewModel: FavoritesViewModel

    init(modelContext: ModelContext) {
        _viewModel = StateObject(wrappedValue: FavoritesViewModel(modelContext: modelContext))
    }

    var body: some View {
        List(viewModel.filteredItems, id: \.id) { item in
            ItemRow(item: item) {
                viewModel.toggleFavorite(item: item)
            } onDelete: {
                viewModel.deleteItem(item: item)
            }
        }
        .navigationTitle("Favoriler")
        .searchable(text: $viewModel.searchText, prompt: "Favorilerde ara...")
        .onChange(of: viewModel.searchText) { _, _ in
            viewModel.updateFilteredItems()
        }
        .onAppear {
            viewModel.fetchFavorites()
        }
    }
}
