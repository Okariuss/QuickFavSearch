//
//  ItemRow.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 17.02.2026.
//

import SwiftUI

struct ItemRow: View {
    let item: CatalogItem
    let onToggleFavorite: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.body)
                
                Text(item.createdAt, style: .date)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Button(action: onToggleFavorite) {
                Image(systemName: item.isFavorite ? "star.fill" : "star")
                    .foregroundColor(item.isFavorite ? .yellow : .gray)
                    .font(.title3)
            }
            .buttonStyle(BorderlessButtonStyle())
        }
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive, action: onDelete) {
                Label("Sil", systemImage: "trash")
            }
        }
    }
}
