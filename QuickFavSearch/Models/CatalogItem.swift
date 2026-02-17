//
//  CatalogItem.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 16.02.2026.
//

import Foundation
import SwiftData

@Model
final class CatalogItem {
    var id: UUID
    var title: String
    var isFavorite: Bool
    var createdAt: Date
    
    init(title: String, isFavorite: Bool = false) {
        self.id = UUID()
        self.title = title
        self.isFavorite = isFavorite
        self.createdAt = Date()
    }
}
