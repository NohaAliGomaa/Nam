//
//  NamNamApp.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 27/12/2025.
//

import SwiftUI
import Kingfisher

@main
struct NamNamApp: App {
    @StateObject private var savedViewModel = SavedMealViewModel()
    init() {
           KingfisherManager.shared.cache.memoryStorage.config.totalCostLimit = 50 * 1024 * 1024
           KingfisherManager.shared.cache.memoryStorage.config.countLimit = 20
           NotificationManager.shared.requestPermission() 
       }
       
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(savedViewModel)
        }
    }
}
