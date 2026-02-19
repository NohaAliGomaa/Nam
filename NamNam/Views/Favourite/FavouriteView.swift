//
//  FavouriteView.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//
import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var savedViewModel: SavedMealViewModel

    var body: some View {
        NavigationStack {
            Group {
                if savedViewModel.favorites.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "heart.slash.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.gray.opacity(0.5))
                        Text("No Favorites Yet")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Text("Tap the ❤️ on any meal to save it here")
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(savedViewModel.favorites, id: \.objectID) { saved in
                                MealsCard(meal: Meal(
                                    idMeal: saved.id ?? "",
                                    strMeal: saved.name ?? "",
                                    strCategory: saved.category,
                                    strArea: saved.area,
                                    strMealThumb: saved.thumbnail
                                ))
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Favorites ❤️")
            .onAppear {
                savedViewModel.fetchFavorites()
            }
        }
    }
}

#Preview {
    FavoritesView()
        .environmentObject(SavedMealViewModel())
}
