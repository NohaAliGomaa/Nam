import SwiftUI
import Kingfisher

struct MealsCard: View {
    
    @State private var isFavorite = false
    @State private var showDatePicker = false
    @State private var selectedDate = Date()
    @State private var isScheduled = false
    @State private var isVisible = false
    @State private var showGuestAlert = false
    @State private var showRemoveFavoriteAlert = false   // ✅ New
    @State private var showRemoveScheduleAlert = false   // ✅ New
    
    var meal: Meal?
    
    @EnvironmentObject var savedViewModel: SavedMealViewModel
    @EnvironmentObject var authManager: AuthenticationManager
    
    var body: some View {
        NavigationLink {
            MealDetailsView(mealID: meal?.idMeal ?? "")
                .environmentObject(savedViewModel)
                .environmentObject(authManager)
        } label: {
            cardContent
        }
        .tint(Color.white)
        .buttonStyle(.plain)
    }
    
    var cardContent: some View {
        ZStack(alignment: .bottomLeading) {
            
            // Background Image
            if let urlString = meal?.thumbnail,
               let url = URL(string: urlString) {
                KFImage(url)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 220)
                    .clipped()
            } else {
                Color.gray
                    .frame(height: 220)
            }
            
            // Gradient Overlay
            LinearGradient(
                colors: [Color.black.opacity(0.7), Color.clear],
                startPoint: .bottom,
                endPoint: .top
            )
            .frame(height: 100)
            .frame(maxWidth: .infinity, alignment: .bottom)
            
            // Meal Info
            LazyVStack(alignment: .leading, spacing: 6) {
                Text(meal?.strMeal ?? "")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                Text(meal?.strCategory ?? "")
                    .font(.headline)
                    .foregroundColor(.white)
                Text(meal?.strArea ?? "")
                    .font(.headline)
                    .foregroundColor(.white)
            }
            .padding()
            
            // Top Buttons
            VStack {
                HStack {
                    Spacer()
                    
                    // 📅 Calendar Button
                    Button {
                        if authManager.user == nil {
                            showGuestAlert = true
                            return
                        }
                        if isScheduled {
                            // ✅ Ask confirmation before removing
                            showRemoveScheduleAlert = true
                        } else {
                            showDatePicker = true
                        }
                    } label: {
                        Image(systemName: isScheduled ? "calendar.badge.checkmark" : "calendar")
                            .foregroundColor(.white)
                            .padding(10)
                            .background(isScheduled ? Color.blue.opacity(0.8) : Color.green.opacity(0.8))
                            .clipShape(Circle())
                    }
                    .buttonStyle(.borderless)
                    // ✅ Remove schedule confirmation
                    .alert("Remove from Schedule?", isPresented: $showRemoveScheduleAlert) {
                        Button("Remove", role: .destructive) {
                            if let meal {
                                savedViewModel.removeScheduled(id: meal.idMeal)
                                isScheduled = false
                            }
                        }
                        Button("Cancel", role: .cancel) {}
                    } message: {
                        Text("Are you sure you want to remove \(meal?.strMeal ?? "this meal") from your schedule?")
                    }
                    
                    // ❤️ Favorite Button
                    Button {
                        if authManager.user == nil {
                            showGuestAlert = true
                            return
                        }
                        if isFavorite {
                            // ✅ Ask confirmation before removing
                            showRemoveFavoriteAlert = true
                        } else {
                            withAnimation(.spring()) {
                                isFavorite = true
                                if let meal {
                                    savedViewModel.toggleFavorite(meal: meal)
                                }
                            }
                        }
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(isFavorite ? .red : .white)
                            .padding(10)
                            .background(Color.black.opacity(0.6))
                            .clipShape(Circle())
                            .scaleEffect(isFavorite ? 1.2 : 1.0)
                            .animation(.spring(), value: isFavorite)
                    }
                    .buttonStyle(.borderless)
                    // ✅ Remove favorite confirmation
                    .alert("Remove from Favorites?", isPresented: $showRemoveFavoriteAlert) {
                        Button("Remove", role: .destructive) {
                            withAnimation(.spring()) {
                                isFavorite = false
                                if let meal {
                                    savedViewModel.toggleFavorite(meal: meal)
                                }
                            }
                        }
                        Button("Cancel", role: .cancel) {}
                    } message: {
                        Text("Are you sure you want to remove \(meal?.strMeal ?? "this meal") from your favorites?")
                    }
                }
                Spacer()
            }
            .padding()
        }
        .frame(maxWidth: .infinity)
        .frame(height: 220)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(radius: 5)
        .padding(.horizontal)
        .opacity(isVisible ? 1 : 0)
        .offset(y: isVisible ? 0 : 50)
        .animation(.spring(response: 0.5, dampingFraction: 0.7), value: isVisible)
        .onAppear {
            if let meal {
                isFavorite = savedViewModel.isFavorite(id: meal.idMeal)
                isScheduled = savedViewModel.isScheduled(id: meal.idMeal)
            }
            withAnimation {
                isVisible = true
            }
        }
        .onDisappear {
            isVisible = false
        }
        .sheet(isPresented: $showDatePicker) {
            scheduleSheet
        }
        .overlay {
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
    }
    
    // MARK: - Schedule Sheet (same logic as MealDetailsView)
    var scheduleSheet: some View {
        VStack(spacing: 20) {
            Text("Schedule Meal")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top)
            
            if let name = meal?.strMeal {
                Text(name)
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
                if let meal {
                    savedViewModel.scheduleMeal(meal: meal, date: selectedDate)
                    NotificationManager.shared.scheduleMealNotification(meal: meal, date: selectedDate)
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
