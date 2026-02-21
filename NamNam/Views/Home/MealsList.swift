import SwiftUI

struct MealsList: View {
    @ObservedObject var viewModel: MealsViewModel
    @EnvironmentObject var savedViewModel: SavedMealViewModel

    var body: some View {
        // ✅ No ScrollView — Home already wraps everything in one
        LazyVStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity)
                    .padding()
            } else if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .padding(.horizontal)
            } else {
                ForEach(viewModel.meals.prefix(5)) { meal in
                    MealsCard(meal: meal)
                }

                if !viewModel.meals.isEmpty {
                    // ✅ Pass the existing viewModel instead of creating a new one
                    NavigationLink {
                        AllMealsView(viewModel: viewModel, filter: .all, title: "All Meals")
                            .environmentObject(savedViewModel)
                    } label: {
                        Text("See All Meals")
                            .font(.headline)
                            .foregroundColor(.green)
                            .padding()
                    }
                }
            }
        }
        .padding(.horizontal)
        .onAppear {
            // ✅ guard is inside loadAllMeals() in ViewModel
            viewModel.loadAllMeals()
        }
    }
}
