import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    @StateObject private var mealsVM = MealsViewModel()
    @StateObject private var categoryVM = CategoriesViewModel()
    @StateObject private var areaVM = AreasViewModel()

    @EnvironmentObject var savedViewModel: SavedMealViewModel
    @EnvironmentObject var authManager: AuthenticationManager

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                
                NavigationStack {
                    Home()
                    // ✅ No navigationDestination needed anymore
                }
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(0)
                
                NavigationStack {
                    ScheduleView()
                }
                .tabItem { Label("Schedule", systemImage: "calendar") }
                .tag(1)
                
                NavigationStack {
                    SearchView(viewModel: mealsVM, categoryViewModel: categoryVM, areaViewModel: areaVM)
                }
                .tabItem { Label("Search", systemImage: "magnifyingglass") }
                .tag(2)
                
                NavigationStack {
                    FavoritesView()
                }
                .tabItem { Label("Favorites", systemImage: "heart.fill") }
                .tag(3)
                
                NavigationStack {
                    ProfileTabView()
                }
                .tabItem { Label("Profile", systemImage: "person.fill") }
                .tag(4)
            }
            .tint(.green)

            // MARK: - Floating Search Button
            Button {
                selectedTab = 2
            } label: {
                ZStack {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 60, height: 60)
                        .shadow(color: .green.opacity(0.4), radius: 10, x: 0, y: 5)
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.white)
                        .font(.system(size: 24, weight: .bold))
                }
            }
            .offset(y: -14)
        }
    }
}

