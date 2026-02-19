import SwiftUI
import Kingfisher

struct MealCard: View {
    @State private var isFavorite = false
    @State private var showDatePicker = false
    @State private var selectedDate = Date()

    var meal: MealDetail?

    var body: some View {
        ZStack {
            // Background Image
            if let urlString = meal?.thumbnail,
               let url = URL(string: urlString) {
                KFImage(url)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 350, height: 300) // fixed frame
                    .clipped()
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 350, height: 300)
                    .clipped()
            }

            // Gradient overlay
            LinearGradient(
                colors: [.black.opacity(0.15), .black.opacity(0.7)],
                startPoint: .top,
                endPoint: .bottom
            )
            .clipShape(RoundedRectangle(cornerRadius: 20))
            
            // Top Buttons
            VStack {
                HStack {
                    Spacer()

                    // Calendar Button
                    Button {
                        showDatePicker.toggle()
                    } label: {
                        Image(systemName: "calendar")
                            .foregroundColor(.white)
                            .font(.system(size: 18))
                            .padding(10)
                            .background(Color.green.opacity(0.8))
                            .clipShape(Circle())
                    }

                    // Favorite Button
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                            isFavorite.toggle()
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
            .padding()
        }
        .frame(width: 350, height: 300) // fixed frame
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(radius: 10)
        .padding()
        .sheet(isPresented: $showDatePicker) {
            DatePicker(
                "Select Date",
                selection: $selectedDate,
                displayedComponents: .date
            )
            .datePickerStyle(.graphical)
            .padding()
        }
    }
}

#Preview {
    MealCard(
    )
}
