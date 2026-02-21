//
//  Onboarding.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 20/02/2026.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var hasSeenOnboarding: Bool
    
    var body: some View {
        TabView {
            VStack(spacing: 20) {
                Image("first")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                
                Text("Welcome to NamNam")
                    .font(.largeTitle.bold())
                
                Text("Discover meals, save favorites, and schedule your meals easily.")
                    .multilineTextAlignment(.center)
                    .padding()
                
                Button("Get Started") {
                    hasSeenOnboarding = true
                }
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.green)
                .cornerRadius(16)
                .padding(.horizontal)
            }
            .padding()
            
            VStack(spacing: 20) {
                Image("calender") 
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .foregroundColor(.green)
                
                Text("Schedule Your Meals")
                    .font(.largeTitle.bold())
                
                Text("Plan ahead by scheduling your meals and get reminders to cook!")
                    .multilineTextAlignment(.center)
                    .padding()
            }
            .padding()
            
            VStack(spacing: 20) {
                Image("fav")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .foregroundColor(.green)
                
                Text("Save Favorites")
                    .font(.largeTitle.bold())
                
                Text("Keep track of your favorite meals and access them anytime.")
                    .multilineTextAlignment(.center)
                    .padding()
                
                Button("Start Now") {
                    hasSeenOnboarding = true
                }
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.green)
                .cornerRadius(16)
                .padding(.horizontal)
            }
            .padding()
        }
        .tabViewStyle(.page)
    }
}
