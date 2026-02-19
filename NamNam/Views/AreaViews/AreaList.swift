//
//  AreaList.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 18/02/2026.
//

import SwiftUI

struct AreaListView: View {
    @ObservedObject var viewModel: AreasViewModel
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 12) {
                
                // Categories (limit to 6 for home)
                ForEach(viewModel.areas.prefix(5)) { area in
                    AreaCard(area: area)
                }
                
                // Small 3-dots navigation
                NavigationLink {
                    AllAreas(viewModel: viewModel)
                } label: {
                    Image(systemName: "ellipsis")
                        .font(.title3)
                        .foregroundColor(.green)
                        .background(.ultraThinMaterial)
                        .clipShape(Circle())
                }
            }
            .padding(.horizontal)
        }
        .onAppear {
            viewModel.loadAreas()
        }
    }
}
