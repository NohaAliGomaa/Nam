import SwiftUI

enum MealsFilter {
    case all
    case category(String)
    case area(String)
}
import SwiftUI

struct AllMealsView: View {
    // ✅ ObservedObject — received from parent, not created here
    @ObservedObject var viewModel: MealsViewModel
    @EnvironmentObject var savedViewModel: SavedMealViewModel

    let filter: MealsFilter
    let title: String

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding(.top, 40)
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()
                } else {
                    ForEach(viewModel.meals) { meal in
                        MealsCard(meal: meal)
                    }
                }
            }
            .padding(.vertical)
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            guard viewModel.meals.isEmpty else { return }
            switch filter {
            case .all:
                viewModel.loadAllMealsFull()
            case .category(let cat):
                viewModel.loadMealsByCategory(cat)
            case .area(let area):
                viewModel.loadMealsByArea(area)
            }
        }
    }
}
