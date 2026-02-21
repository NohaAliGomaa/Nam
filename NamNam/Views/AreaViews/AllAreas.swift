import SwiftUI

struct AllAreas: View {
    @ObservedObject var viewModel: AreasViewModel
    @EnvironmentObject var savedViewModel: SavedMealViewModel
    @State private var searchText = ""

    var filtered: [AreaItem] {
        if searchText.isEmpty {
            return viewModel.areas
        } else {
            return viewModel.areas.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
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
                ForEach(filtered) { area in
                    NavigationLink {
                        // ✅ Pass a fresh MealsViewModel for each area
                        AllMealsView(
                            viewModel: MealsViewModel(),
                            filter: .area(area.name),
                            title: area.name
                        )
                        .environmentObject(savedViewModel)
                    } label: {
                        AreaCard(area: area)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .navigationTitle("All Areas")
        .searchable(text: $searchText, prompt: "Search areas")
    }
}
