//
//  AllAreas.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 18/02/2026.
//

import SwiftUI

struct AllAreas: View {
    @ObservedObject var viewModel: AreasViewModel
    @State private var searchText = ""
    
    var filtered: [AreaItem] {
        if searchText.isEmpty {
            return viewModel.areas
        } else {
            return viewModel.areas.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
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
                ForEach(filtered) { area in
                    AreaCard(area: area)
                }
            }
            .padding()
        }
        .navigationTitle("All Categories")
        .searchable(text: $searchText,
                    prompt: "Search categories")
    }
}

