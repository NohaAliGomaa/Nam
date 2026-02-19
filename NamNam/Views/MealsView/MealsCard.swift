import SwiftUI
import Kingfisher

struct MealsCard: View {
    @State private var isFavorite = false
    @State private var showDatePicker = false
    @State private var selectedDate = Date()
    @State private var isScheduled = false
    @State private var isVisible = false

    var meal: Meal?
    @EnvironmentObject var savedViewModel: SavedMealViewModel

    var body: some View {
        ZStack {
            // Background Image
            if let urlString = meal?.thumbnail,
               let url = URL(string: urlString) {
                KFImage(url)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 220)
                    .clipped()
                    .allowsHitTesting(false) // 👈 key fix
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 220)
                    .clipped()
                    .allowsHitTesting(false) // 👈
            }

            // Top Buttons — your original structure unchanged
            VStack {
                HStack {
                    Spacer()

                    // Calendar Button
                    Button {
                        if isScheduled {
                            // second tap — remove schedule
                            if let meal {
                                savedViewModel.removeScheduled(id: meal.idMeal)
                                isScheduled = false
                            }
                        } else {
                            // first tap — open picker
                            showDatePicker = true
                        }
                    } label: {
                        Image(systemName: isScheduled ? "calendar.badge.checkmark" : "calendar")
                            .foregroundColor(.white)
                            .padding(10)
                            .background(isScheduled ? Color.blue.opacity(0.8) : Color.green.opacity(0.8))
                            .clipShape(Circle())
                    }

                    // Favorite Button
                    Button {
                        withAnimation(.spring()) {
                            isFavorite.toggle()
                            if let meal {
                                savedViewModel.toggleFavorite(meal: meal) // 👈 added
                            }
                        }
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(isFavorite ? .red : .white)
                            .padding(10)
                            .background(Color.black.opacity(0.6))
                            .clipShape(Circle())
                            .scaleEffect(isFavorite ? 1.2 : 1.0)
                    }
                }
                Spacer()
            }
            .padding()

            // Bottom Text — your original unchanged
            VStack {
                Spacer()
                Text(meal?.strMeal ?? "")
                    .font(.headline)
                    .foregroundColor(.white)
                Text(meal?.strCategory ?? "")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
                Text(meal?.strArea ?? "")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
            }
            .allowsHitTesting(false) // 👈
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
                isFavorite = savedViewModel.isFavorite(id: meal.idMeal) // 👈 load saved state
                isScheduled = savedViewModel.isScheduled(id: meal.idMeal)
            }
            withAnimation {
                isVisible = true
            }
        }
        .onDisappear {
            isVisible = false
        }

        // Sheet — upgraded with confirm button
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

                DatePicker("Select Date", selection: $selectedDate , in: Date()..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .padding()

                Button {
                    if let meal {
                        savedViewModel.scheduleMeal(meal: meal, date: selectedDate)
                        NotificationManager.shared.scheduleMealNotification(meal: meal, date: selectedDate) // 👈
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
    MealsCard()
        .environmentObject(SavedMealViewModel())
}
