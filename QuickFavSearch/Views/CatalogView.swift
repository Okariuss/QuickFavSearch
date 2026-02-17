//
//  CatalogView.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 16.02.2026.
//

import SwiftUI
import SwiftData

struct CatalogView: View {
    @Environment(\.modelContext) private var modelContext

    @StateObject private var viewModel: CatalogViewModel

    @State private var showingAddSheet = false

    init(modelContext: ModelContext) {
        _viewModel = StateObject(wrappedValue: CatalogViewModel(modelContext: modelContext))
    }

    var body: some View {
        List(viewModel.filteredItems, id: \.id) { item in
            ItemRow(item: item) {
                viewModel.toggleFavorite(item: item)
            } onDelete: {
                viewModel.deleteItem(item: item)
            }
        }
        .navigationTitle("Katalog")
        .searchable(text: $viewModel.searchText, prompt: "Katalogda ara...")
        .onChange(of: viewModel.searchText) { _, _ in
            viewModel.updateFilteredItems()
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { showingAddSheet = true } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            AddItemSheet(onAdd: viewModel.addItem, isPresented: $showingAddSheet)
        }
    }
}
