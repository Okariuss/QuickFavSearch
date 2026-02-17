//
//  AddItemSheet.swift
//  QuickFavSearch
//
//  Created by Okan Orkun on 17.02.2026.
//

import SwiftUI

struct AddItemSheet: View {
    let onAdd: (String) -> Void
    @Binding var isPresented: Bool
    @State private var itemText: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Item başlığı", text: $itemText)
                }
                
                Section {
                    Button("Ekle") {
                        if !itemText.trimmingCharacters(in: .whitespaces).isEmpty {
                            onAdd(itemText)
                            isPresented = false
                        }
                    }
                    .disabled(itemText.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .navigationTitle("Yeni Item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("İptal") {
                        isPresented = false
                    }
                }
            }
        }
    }
}
