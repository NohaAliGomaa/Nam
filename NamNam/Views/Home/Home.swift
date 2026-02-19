import SwiftUI

struct Home: View {
    @StateObject private var mealViewModel = MealDetailViewModel()
    @StateObject private var mealsViewModel = MealsViewModel()
    @StateObject private var areaViewModel = AreasViewModel()
    @StateObject private var categoriesViewModel = CategoriesViewModel()

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 20) {
                
                // Greeting
                Text("Hello 👋")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)
                
                // Today's Meal Label
                Text("Today's Meal")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.horizontal)
                
                // Meal Card
                MealCard(meal: mealViewModel.meal)
                
                // Categories Label
                Text("Categories")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.horizontal)
                
                // Category List
                CategoryListView(viewModel: categoriesViewModel)
                
//                // Areas Label
//                Text("Countries")
//                    .font(.title2)
//                    .fontWeight(.semibold)
//                    .padding(.horizontal)
//                
//                // AreaList
//                AreaListView(viewModel: areaViewModel)
                
                // Meals Label
                Text("Other Meals")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.horizontal)
                
                //Meals
                MealsList(viewModel: mealsViewModel)
                    .environmentObject(SavedMealViewModel())
            }
            .padding(.vertical)
        }
        .onAppear {
            mealViewModel.loadRandomMeal()
        }
    }
}

#Preview {
    Home()
}
