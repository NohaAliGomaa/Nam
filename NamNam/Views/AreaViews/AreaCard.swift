//
//  AreaCard.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 18/02/2026.
//

import SwiftUI

struct AreaCard: View {
    var area : AreaItem
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                

                Circle()
                    .fill(Color.green.opacity(0.2))
                    .frame(width: 80, height: 80)
                
                Text(area.emoji) // emoji string
                    .font(.system(size: 50)) // big emoji
            
            }

            // Category Name
            Text(area.name)
                .font(.headline)
                .padding(12)
                .fontWeight(.bold)
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .frame(width: 120)
        }
        .padding(.horizontal, 8)
    }
}
