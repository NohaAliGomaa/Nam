import SwiftUI

struct Home: View {
    @StateObject private var mealViewModel = MealDetailViewModel()
    @StateObject private var mealsViewModel = MealsViewModel()
    @StateObject private var categoriesViewModel = CategoriesViewModel()

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 20) {

                Text("Hello 👋")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)

                Text("Today's Meal")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.horizontal)

                MealCard(meal: mealViewModel.meal)

                Text("Categories")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.horizontal)

                CategoryListView(viewModel: categoriesViewModel)

                Text("Other Meals")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.horizontal)

                MealsList(viewModel: mealsViewModel) // 👈 no environmentObject here
            }
            .padding(.vertical)
        }
        .onAppear {
            guard mealViewModel.meal == nil else { return }
            mealViewModel.loadRandomMeal()
        }
    }
}
#Preview {
    Home()
}
