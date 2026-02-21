import SwiftUI
import Kingfisher
import WebKit

struct MealDetailsView: View {
    
    let mealID: String
    
    @StateObject private var viewModel = MealDetailViewModel()
    @EnvironmentObject var savedViewModel: SavedMealViewModel
    @EnvironmentObject var authManager: AuthenticationManager  // ✅ Added
    @Environment(\.dismiss) private var dismiss
    @State private var showRemoveFavoriteAlert = false
    @State private var showRemoveScheduleAlert = false
    
    @State private var isFavorite = false
    @State private var showDatePicker = false
    @State private var selectedDate = Date()
    @State private var isScheduled = false
    @State private var showGuestAlert = false  // ✅ Added

    var body: some View {
        ZStack {
            if viewModel.isLoading {
                ProgressView()
                    .scaleEffect(1.3)
            } else if let meal = viewModel.meal {
                contentView(meal: meal)
            } else if let error = viewModel.errorMessage {
                VStack(spacing: 20) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 50))
                        .foregroundColor(.red)
                    Text(error)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                    Button("Retry") {
                        viewModel.loadMealDetail(id: mealID)
                    }
                    .buttonStyle(.bordered)
                }
                .padding()
            }
            
            // ✅ Same guest alert overlay as MealsCard
            if showGuestAlert {
                ZStack {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 20) {
                        Text("Sign In Required")
                            .font(.headline)
                            .bold()
                        
                        VStack(spacing: 4) {
                            Text("Please sign in to add meals to favorites")
                            Text("or schedule them.")
                        }
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.gray)
                        
                        Button {
                            showGuestAlert = false
                        } label: {
                            Text("OK")
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .cornerRadius(12)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(20)
                    .padding(40)
                    .shadow(radius: 20)
                }
                .transition(.opacity)
                .animation(.easeInOut, value: showGuestAlert)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                HStack(spacing: 16) {
                    
                    // 📅 Calendar Button
                    Button {
                        if authManager.user == nil {
                            showGuestAlert = true
                            return
                        }
                        if isScheduled {
                            showRemoveScheduleAlert = true  // ✅ confirmation
                        } else {
                            showDatePicker = true
                        }
                    } label: {
                        Image(systemName: isScheduled ? "calendar.badge.checkmark" : "calendar")
                            .foregroundColor(isScheduled ? .blue : .white)
                    }
                    .alert("Remove from Schedule?", isPresented: $showRemoveScheduleAlert) {
                        Button("Remove", role: .destructive) {
                            savedViewModel.removeScheduled(id: mealID)
                            isScheduled = false
                        }
                        Button("Cancel", role: .cancel) {}
                    } message: {
                        Text("Are you sure you want to remove this meal from your schedule?")
                    }
                    
                    // ❤️ Favorite Button
                    Button {
                        if authManager.user == nil {
                            showGuestAlert = true
                            return
                        }
                        if isFavorite {
                            showRemoveFavoriteAlert = true  // ✅ confirmation
                        } else {
                            withAnimation(.spring()) {
                                isFavorite = true
                                if let meal = viewModel.meal {
                                    let mealForSaving = Meal(
                                        idMeal: meal.idMeal,
                                        strMeal: meal.strMeal,
                                        strCategory: meal.strCategory,
                                        strArea: meal.strArea,
                                        strMealThumb: meal.strMealThumb
                                    )
                                    savedViewModel.toggleFavorite(meal: mealForSaving)
                                }
                            }
                        }
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(isFavorite ? .red : .white)
                            .scaleEffect(isFavorite ? 1.2 : 1.0)
                            .animation(.spring(), value: isFavorite)
                    }
                    .alert("Remove from Favorites?", isPresented: $showRemoveFavoriteAlert) {
                        Button("Remove", role: .destructive) {
                            withAnimation(.spring()) {
                                isFavorite = false
                                if let meal = viewModel.meal {
                                    let mealForSaving = Meal(
                                        idMeal: meal.idMeal,
                                        strMeal: meal.strMeal,
                                        strCategory: meal.strCategory,
                                        strArea: meal.strArea,
                                        strMealThumb: meal.strMealThumb
                                    )
                                    savedViewModel.toggleFavorite(meal: mealForSaving)
                                }
                            }
                        }
                        Button("Cancel", role: .cancel) {}
                    } message: {
                        Text("Are you sure you want to remove this meal from your favorites?")
                    }
                }
            }
        }
        .onAppear {
            viewModel.loadMealDetail(id: mealID)
            isFavorite = savedViewModel.isFavorite(id: mealID)
            isScheduled = savedViewModel.isScheduled(id: mealID)
        }
        .sheet(isPresented: $showDatePicker) {
            scheduleSheet
                .presentationDetents([.medium, .large])
                .presentationCornerRadius(30)
        }
    }
}

// MARK: - Private Views
private extension MealDetailsView {

    func contentView(meal: MealDetail) -> some View {
        ScrollView {
            VStack(spacing: 0) {
                
                // MARK: Header Image with Gradient & Title
                ZStack(alignment: .bottom) {
                    KFImage(URL(string: meal.thumbnail))
                        .resizable()
                        .scaledToFill()
                        .frame(height: 300)
                        .clipped()
                    LinearGradient(
                        gradient: Gradient(colors: [.clear, .black.opacity(0.7)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 300)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(meal.name)
                            .font(.title.bold())
                            .foregroundColor(.white)
                        Text("\(meal.category) • \(meal.area)")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                }
                
                // MARK: Meal Content
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Ingredients
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Ingredients")
                            .font(.title2.bold())
                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHStack(spacing: 16) {
                                ForEach(meal.ingredients) { ingredient in
                                    IngredientCircleView(ingredient: ingredient)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    
                    Divider()
                    
                    // Instructions
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Instructions")
                            .font(.title2.bold())
                        Text(meal.instructions)
                            .font(.body)
                            .foregroundColor(.secondary)
                            .lineSpacing(4)
                    }
                    
                    Divider()
                    
                    // YouTube Video
                    if let videoID = meal.youtubeURL.youtubeID {
                        Text("Video Tutorial")
                            .font(.title2.bold())
                        YouTubeView(videoID: videoID)
                            .frame(height: 220)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                }
                .padding()
            }
            .cornerRadius(50)
        }
        .ignoresSafeArea(edges: .top)
    }

    // ✅ Schedule sheet — same as MealsCard
    var scheduleSheet: some View {
        VStack(spacing: 20) {
            Text("Schedule Meal")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top)

            if let meal = viewModel.meal {
                Text(meal.name)
                    .font(.headline)
                    .foregroundColor(.gray)
            }

            DatePicker(
                "Select Date",
                selection: $selectedDate,
                in: Date()...,
                displayedComponents: .date
            )
            .datePickerStyle(.graphical)
            .padding()

            Button {
                if let meal = viewModel.meal {
                    let mealForScheduling = Meal(
                        idMeal: meal.idMeal,
                        strMeal: meal.strMeal,
                        strCategory: meal.strCategory,
                        strArea: meal.strArea,
                        strMealThumb: meal.strMealThumb
                    )
                    savedViewModel.scheduleMeal(meal: mealForScheduling, date: selectedDate)
                    NotificationManager.shared.scheduleMealNotification(meal: mealForScheduling, date: selectedDate)
                    isScheduled = true
                }
                showDatePicker = false
            } label: {
                Text("Save to Schedule")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(16)
                    .padding(.horizontal)
            }

            Button("Cancel") {
                showDatePicker = false
            }
            .foregroundColor(.red)
            .padding(.bottom)
        }
        .presentationDetents([.medium])
    }
}

// MARK: - Ingredient Circle View
struct IngredientCircleView: View {
    let ingredient: Ingredient

    var body: some View {
        VStack(spacing: 8) {
            KFImage(URL(string: ingredient.thumbnailURL))
                .resizable()
                .placeholder {
                    Circle()
                        .fill(Color.gray.opacity(0.2))
                        .overlay {
                            Image(systemName: "leaf.fill")
                                .foregroundColor(.gray)
                        }
                }
                .scaledToFill()
                .frame(width: 80, height: 80)
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .stroke(Color.gray.opacity(0.3), lineWidth: 2)
                }

            Text(ingredient.name)
                .font(.caption)
                .fontWeight(.medium)
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .frame(width: 80)

            Text(ingredient.measure)
                .font(.caption2)
                .foregroundColor(.gray)
                .lineLimit(1)
                .frame(width: 80)
        }
    }
}

// MARK: - YouTube View
struct YouTubeView: UIViewRepresentable {
    let videoID: String

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.scrollView.isScrollEnabled = false
        webView.backgroundColor = .clear
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        guard let url = URL(string: "https://www.youtube.com/embed/\(videoID)?playsinline=1") else { return }
        uiView.load(URLRequest(url: url))
    }
}

// MARK: - YouTube ID Extractor
private extension String {
    var youtubeID: String? {
        guard let url = URL(string: self),
              let host = url.host,
              host.contains("youtube.com") || host.contains("youtu.be") else { return nil }
        if host.contains("youtu.be") { return url.lastPathComponent }
        else if let queryItems = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems {
            return queryItems.first(where: { $0.name == "v" })?.value
        }
        return nil
    }
}
