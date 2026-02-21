import SwiftUI
import Kingfisher

struct CategoryCard: View {
    var category: Category

    var body: some View {
        VStack(spacing: 8) {
            KFImage(URL(string: category.strCategoryThumb ?? ""))
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                // ✅ Pop-out shadow effect
                .shadow(color: .black.opacity(0.25), radius: 8, x: 0, y: 6)
                .scaleEffect(1.05)
            
            Text(category.strCategory)
                .font(.caption)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding()
        // ✅ Light green background
        .background(Color.green.opacity(0.65))
        .cornerRadius(16)
        // ✅ Subtle card shadow
        .shadow(color: .green.opacity(0.15), radius: 6, x: 0, y: 3)
    }
}
