//
//  ContentView.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 27/12/2025.
//

import SwiftUI
import CoreData


struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @EnvironmentObject var savedViewModel: SavedMealViewModel
    @EnvironmentObject var authManager: AuthenticationManager // Add this
    
    var body: some View {
            MainTabView()
                .environmentObject(savedViewModel)
                .environmentObject(authManager) // Pass to tabs
    }
}
