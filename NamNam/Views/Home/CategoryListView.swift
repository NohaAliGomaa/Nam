import SwiftUI

struct CategoryListView: View {
    @ObservedObject var viewModel: CategoriesViewModel
    @EnvironmentObject var savedViewModel: SavedMealViewModel

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(viewModel.categories.prefix(6)) { category in
                    // ✅ Single NavigationLink wrapping CategoryCard
                    NavigationLink {
                        AllMealsView(
                            viewModel: MealsViewModel(),
                            filter: .category(category.strCategory),
                            title: category.strCategory
                        )
                        .environmentObject(savedViewModel)
                    } label: {
                        CategoryCard(category: category)
                    }
                    .buttonStyle(.plain)
                }

                NavigationLink {
                    AllCategoriesView(viewModel: viewModel)
                        .environmentObject(savedViewModel)
                } label: {
                    Image(systemName: "ellipsis")
                        .font(.title3)
                        .padding(10)
                        .foregroundColor(.green)
                        .background(.ultraThinMaterial)
                        .clipShape(Circle())
                }
            }
            .padding(.horizontal)
        }
        .onAppear {
            guard viewModel.categories.isEmpty else { return }
            viewModel.loadCategories()
        }
    }
}
