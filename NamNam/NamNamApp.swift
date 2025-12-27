//
//  NamNamApp.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 27/12/2025.
//

import SwiftUI

@main
struct NamNamApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
