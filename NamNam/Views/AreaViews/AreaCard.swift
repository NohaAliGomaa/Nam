import SwiftUI

struct AreaCard: View {
    var area: AreaItem

    var body: some View {
        VStack(spacing: 8) {
            Text(area.emoji)
                .font(.system(size: 40))
                // ✅ Same pop-out shadow as CategoryCard image
                .shadow(color: .black.opacity(0.25), radius: 8, x: 0, y: 6)
                .scaleEffect(1.05)

            Text(area.name)
                .font(.caption)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding()
        // ✅ Same light green background as CategoryCard
        .background(Color.green.opacity(0.65))
        .cornerRadius(16)
        // ✅ Same subtle card shadow
        .shadow(color: .green.opacity(0.15), radius: 6, x: 0, y: 3)
    }
}
