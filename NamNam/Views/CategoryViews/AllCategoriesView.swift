import SwiftUI

struct AllCategoriesView: View {
    @ObservedObject var viewModel: CategoriesViewModel
    @EnvironmentObject var savedViewModel: SavedMealViewModel
    @State private var searchText = ""

    var filtered: [Category] {
        if searchText.isEmpty {
            return viewModel.categories
        } else {
            return viewModel.categories.filter {
                $0.strCategory.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                // ✅ Use filtered not viewModel.categories.prefix(6)
                ForEach(filtered) { category in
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
            }
            .padding()
        }
        .navigationTitle("All Categories")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: $searchText, prompt: "Search categories")
        .onAppear {
            guard viewModel.categories.isEmpty else { return }
            viewModel.loadCategories()
        }
    }
}
