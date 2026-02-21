import SwiftUI

struct SearchView: View {
    
    @ObservedObject var viewModel: MealsViewModel
    @ObservedObject var categoryViewModel: CategoriesViewModel
    @ObservedObject var areaViewModel: AreasViewModel
    
    @State private var searchText = ""
    
    // MARK: - Filtered Meals
    private var filteredMeals: [Meal] {
        guard !searchText.isEmpty else { return viewModel.meals }
        
        return viewModel.meals.filter {
            $0.name.lowercased().contains(searchText.lowercased())
        }
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 24) {
                
                // MARK: - Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Search meals...", text: $searchText)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                // MARK: - Categories & Areas (Hide if searching)
                if searchText.isEmpty {
                    // Categories Section
                    Text("Categories")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .padding(.horizontal)

                    CategoryListView(viewModel: categoryViewModel)
                    
                    // Areas Section
                    Text("Areas")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .padding(.horizontal)

                    AreaListView(viewModel: areaViewModel)
                }
                
                // MARK: - Meals Section
                LazyVStack(alignment: .leading, spacing: 16) {
                    
                    Text("All Meals")
                        .font(.title3)
                        .bold()
                        .padding(.horizontal)
                    
                    ForEach(filteredMeals) { meal in
                        MealsCard(meal: meal)
                            .padding(.horizontal)
                    }
                }
            }
            .padding(.top)
        }
        .navigationTitle("Search for a Meal")
        .onAppear {
            if viewModel.meals.isEmpty {
                viewModel.loadAllMeals()
            }
        }
    }
}
