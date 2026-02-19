//
//  MealsList.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 18/02/2026.
//

import SwiftUI

struct MealsList: View {
    @ObservedObject var viewModel: MealsViewModel

    var body: some View {
            ScrollView {
                LazyVStack(spacing: 16) {

                    // Show only first 5
                    ForEach(viewModel.meals.prefix(5)) { item in
                        MealsCard(meal: item)
                            .environmentObject(SavedMealViewModel())
                    }

                    // More Button
                    if viewModel.meals.count > 5 {
                        NavigationLink(destination: AllMealsView(viewModel: viewModel)) {
                            Text("More...")
                                .font(.headline)
                                .foregroundColor(.green)
                                .padding()
                        }
                    }
                }
                .padding()
            }
            .onAppear {
                guard viewModel.meals.isEmpty else { return }
                viewModel.loadAllMeals()
            }
    }
}
