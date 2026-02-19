//
//  Untitled.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 18/02/2026.
//
import Foundation
import SwiftUI

struct AllMealsView: View {
    @ObservedObject var viewModel: MealsViewModel

    var body: some View {
        VStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.meals) { item in
                        MealsCard(meal: item)
                    }
                }
                .padding(.horizontal)
            }
        }.onAppear(){
            guard viewModel.meals.isEmpty else { return } // 👈
            viewModel.loadAllMeals()
        }
        .navigationTitle("All Meals")
    }
}

