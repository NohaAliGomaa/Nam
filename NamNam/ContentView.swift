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
    
    var body: some View {
        NavigationStack {
           MainTabView()
                .environmentObject(SavedMealViewModel()) 
        }

    }

}


