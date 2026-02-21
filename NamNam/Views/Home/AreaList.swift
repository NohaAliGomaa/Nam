//
//  AreaList.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 18/02/2026.
//

import SwiftUI

struct AreaListView: View {
    @ObservedObject var viewModel: AreasViewModel
    @EnvironmentObject var savedViewModel: SavedMealViewModel
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 12) {
                
                ForEach(viewModel.areas.prefix(5)) { area in
                    AreaCard(area: area)
                }
                
                // 3-dots navigation to all areas
                NavigationLink {
                    AllAreas(viewModel: viewModel)
                        .environmentObject(savedViewModel)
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
