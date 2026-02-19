//
//  AllCategoriesView.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 18/02/2026.
//

import SwiftUI

struct AllCategoriesView: View {
    @ObservedObject var viewModel: CategoriesViewModel
    @State private var searchText = ""
    
    var filtered: [Category] {
        if searchText.isEmpty {
            return viewModel.categories
        } else {
            return viewModel.categories.filter {
                $0.strCategory.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(filtered) { category in
                    CategoryCard(category: category)
                }
            }
            .padding()
        }
        .navigationTitle("All Categories")
        .searchable(text: $searchText,
                    prompt: "Search categories")
    }
}
