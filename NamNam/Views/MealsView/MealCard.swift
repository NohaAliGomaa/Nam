import SwiftUI
import Kingfisher

struct MealCard: View {
    @State private var isFavorite = false
    @State private var showDatePicker = false
    @State private var selectedDate = Date()
    @State private var isScheduled = false

    var meal: MealDetail?
    @EnvironmentObject var savedViewModel: SavedMealViewModel

    var body: some View {
        ZStack {
            // Background Image
            if let urlString = meal?.thumbnail,
               let url = URL(string: urlString) {
                KFImage(url)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 350, height: 300)
                    .clipped()
                    .allowsHitTesting(false) // 👈
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 350, height: 300)
                    .clipped()
                    .allowsHitTesting(false) // 👈
            }

            // Gradient overlay
            LinearGradient(
                colors: [.black.opacity(0.15), .black.opacity(0.7)],
                startPoint: .top,
                endPoint: .bottom
            )
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .allowsHitTesting(false) // 👈

            // Top Buttons — your exact structure
            VStack {
                HStack {
                    Spacer()

                    // Calendar Button
                    Button {
                        if isScheduled {
                            if let meal {
                                let mealId = meal.idMeal
                                savedViewModel.removeScheduled(id: mealId)
                                isScheduled = false
                            }
                        } else {
                            showDatePicker = true
                        }
                    } label: {
                        Image(systemName: isScheduled ? "calendar.badge.checkmark" : "calendar")
                            .foregroundColor(.white)
                            .font(.system(size: 18))
                            .padding(10)
                            .background(isScheduled ? Color.blue.opacity(0.8) : Color.green.opacity(0.8))
                            .clipShape(Circle())
                    }

                    // Favorite Button
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                            isFavorite.toggle()
                            if let meal {
                                // Convert MealDetail to Meal for saving
                                let mealToSave = Meal(
                                    idMeal: meal.idMeal,
                                    strMeal: meal.strMeal,
                                    strCategory: meal.strCategory,
                                    strArea: meal.strArea,
                                    strMealThumb: meal.thumbnail
                                )
                                savedViewModel.toggleFavorite(meal: mealToSave)
                            }
                        }
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(isFavorite ? .red : .white)
                            .font(.system(size: 18))
                            .padding(10)
                            .background(Color.gray.opacity(0.7))
                            .clipShape(Circle())
                            .scaleEffect(isFavorite ? 1.2 : 1.0)
                            .rotationEffect(.degrees(isFavorite ? 360 : 0))
                    }
                }
                Spacer()
            }
            .padding()

            // Bottom Text
            VStack {
                Spacer()
                Text(meal?.strMeal ?? "Delicious Burger")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                Text(meal?.strCategory ?? "Category")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.9))
                Text(meal?.strArea ?? "Area")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.9))
            }
            .allowsHitTesting(false) // 👈
            .padding()
        }
        .frame(width: 350, height: 300)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(radius: 10)
        .padding()
        .onAppear {
            if let meal {
                isFavorite = savedViewModel.isFavorite(id: meal.idMeal)
                isScheduled = savedViewModel.isScheduled(id: meal.idMeal)
            }
        }
        // Schedule Sheet
        .sheet(isPresented: $showDatePicker) {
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

                DatePicker("Select Date", selection: $selectedDate, in: Date()..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .padding()

                Button {
                    if let meal {
                        let mealToSave = Meal(
                            idMeal: meal.idMeal,
                            strMeal: meal.strMeal,
                            strCategory: meal.strCategory,
                            strArea: meal.strArea,
                            strMealThumb: meal.thumbnail
                        )
                        savedViewModel.scheduleMeal(meal: mealToSave, date: selectedDate)
                        NotificationManager.shared.scheduleMealNotification(meal: mealToSave, date: selectedDate)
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

                Button {
                    showDatePicker = false
                } label: {
                    Text("Cancel")
                        .foregroundColor(.red)
                        .padding(.bottom)
                }
            }
            .presentationDetents([.medium])
        }
    }
}

#Preview {
    MealCard()
        .environmentObject(SavedMealViewModel())
}
