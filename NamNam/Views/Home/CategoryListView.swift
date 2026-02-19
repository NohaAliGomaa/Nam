import SwiftUI

struct CategoryListView: View {
    @ObservedObject var viewModel: CategoriesViewModel
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 12) {
                
                // Categories (limit to 6 for home)
                ForEach(viewModel.categories.prefix(6)) { category in
                    CategoryCard(category: category)
                }
                
                // Small 3-dots navigation
                NavigationLink {
                    AllCategoriesView(viewModel: viewModel)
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
            viewModel.loadCategories()
        }
    }
}
