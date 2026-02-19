//
//  MainTabView.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView (selection: $selectedTab){
                Home()
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }.tag(0)
                
                ScheduleView()
                    .tabItem {
                        Label("Schedule", systemImage: "calendar")
                    }.tag(1)
                
                Color.clear
                    .tabItem {
                        Label("", systemImage: "")
                    }
                    .tag(2)
                
                FavoritesView()
                    .tabItem {
                        Label("Favorites", systemImage: "heart.fill")
                    } .tag(3)
                
                ProfileIView()
                    .tabItem {
                        Label("Profile", systemImage: "person.fill")
                    } .tag(4)
            }.tint(.green)
            Button {
                          // your action here
                          selectedTab = 2
                      } label: {
                          ZStack {
                              Circle()
                                  .fill(Color.green)
                                  .frame(width: 60, height: 60)
                                  .shadow(color: .green.opacity(0.4), radius: 10, x: 0, y: 5)
                              
                              Image(systemName: "plus")
                                  .foregroundColor(.white)
                                  .font(.system(size: 24, weight: .bold))
                          }
                      }
                      .offset(y: -10)
        }
    }
}

#Preview {
    MainTabView()
}
