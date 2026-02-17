//
//  AppRootView.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 16.02.2026.
//

import SwiftUI

struct AppRootView: View {
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        TabView {
            NavigationStack {
                CatalogView(modelContext: modelContext)
            }
            .tabItem {
                Label("Katalog", systemImage: "list.bullet")
            }
            
            NavigationStack {
                FavoritesView(modelContext: modelContext)
            }
            .tabItem {
                Label("Favoriler", systemImage: "star.fill")
            }
        }
    }
}
