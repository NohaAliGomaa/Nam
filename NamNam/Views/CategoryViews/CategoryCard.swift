//
//  MealCard.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 23/01/2026.
//

import SwiftUI
import Kingfisher

struct CategoryCard: View {
    var category: Category
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                // Kingfisher Image
                if let url = URL(string: category.thumbnail) {
                    KFImage(url)
                        .placeholder {
                            ProgressView()
                        }
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 60))
                }
            }

            // Category Name
            Text(category.strCategory)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .frame(width: 120)
        }
        .padding(.horizontal, 8)
    }
}


