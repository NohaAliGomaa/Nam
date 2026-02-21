import SwiftUI

struct Home: View {
    @StateObject private var mealViewModel = MealDetailViewModel()
    @StateObject private var mealsViewModel = MealsViewModel()
    @StateObject private var categoriesViewModel = CategoriesViewModel()
    @EnvironmentObject var authManager: AuthenticationManager
    @EnvironmentObject var savedViewModel: SavedMealViewModel

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 28) {

                // MARK: - Greeting
                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome back ✨")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(authManager.user?.displayName ?? "Guest")
                        .font(.title)
                        .fontWeight(.bold)
                }
                .padding(.horizontal)

                // MARK: - Today's Recommendation
                Text("Today's Recommendation")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .padding(.horizontal)

                if mealViewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding()
                } else if let meal = mealViewModel.randomMeal {
                    MealsCard(meal: meal)
                } else if let error = mealViewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding(.horizontal)
                }

                // MARK: - Categories
                Text("Browse Categories")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .padding(.horizontal)

                CategoryListView(viewModel: categoriesViewModel)

                // MARK: - Explore Meals
                Text("Explore More Meals 🔭")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .padding(.horizontal)

                MealsList(viewModel: mealsViewModel)
            }
            .padding(.vertical, 20)
        }
        .navigationTitle("Discover🥘")
        .navigationBarTitleDisplayMode(.large)
        .task { @MainActor in
            await mealViewModel.loadRandomMeal()
            
            if categoriesViewModel.categories.isEmpty {
                categoriesViewModel.loadCategories()
            }
            if mealsViewModel.meals.isEmpty {
                mealsViewModel.loadAllMeals()
            }
        }
    }
}
