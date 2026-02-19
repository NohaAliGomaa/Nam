//
//  SavedMealViewModel.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//
import Foundation
import SwiftUI

@MainActor
final class SavedMealViewModel: ObservableObject {
    @Published var favorites: [SavedMeal] = []
    @Published var scheduled: [SavedMeal] = []
    
    private let repository: SavedMealRepositoryProtocol
    
    init(repository: SavedMealRepositoryProtocol = SavedMealRepository()) {
        self.repository = repository
    }
    
    func isFavorite(id: String) -> Bool {
        repository.isFavorite(id: id)
    }

    func toggleFavorite(meal: Meal) {
        if repository.isFavorite(id: meal.idMeal) { // stays the same
            repository.removeFavorite(id: meal.idMeal)
        } else {
            repository.saveFavorite(meal: meal)
        }
    }
    
    func fetchFavorites() {
        favorites = repository.fetchFavorites()
    }
    
    func scheduleMeal(meal: Meal, date: Date) {
        repository.scheduleMeal(meal: meal, date: date)
        fetchScheduled()
    }
    
    func fetchScheduled() {
        scheduled = repository.fetchScheduled()
    }
    func isScheduled(id: String) -> Bool {
        repository.isScheduled(id: id)
    }
    func removeScheduled(id: String) {
        repository.removeScheduled(id: id)
        NotificationManager.shared.cancelNotification(mealId: id)
        fetchScheduled()
    }
}
