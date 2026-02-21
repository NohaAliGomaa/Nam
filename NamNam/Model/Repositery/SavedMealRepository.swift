//
//  SavedMealRepository.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//
import Foundation

class SavedMealRepository: SavedMealRepositoryProtocol {
    private let coreData = CoreDataManager.shared
    
    func saveFavorite(meal: Meal) {
        coreData.saveFavorite(meal: meal)
    }
    
    func removeFavorite(id: String) {
        coreData.removeFavorite(id: id)
    }
    
    func isFavorite(id: String) -> Bool {
        coreData.isFavorite(id: id)
    }
    
    func fetchFavorites() -> [SavedMeal] {
        coreData.fetchFavorites()
    }
    
    func scheduleMeal(meal: Meal, date: Date) {
        coreData.scheduleeMeal(meal: meal, date: date)
    }
    
    func fetchScheduled() -> [SavedMeal] {
        coreData.fetchScheduled()
    }
    func isScheduled(id: String) -> Bool {
        coreData.isScheduled(id: id)
    }
    func removeScheduled(id: String) {
        coreData.removeScheduled(id: id)
    }
    func clearAll() {
        coreData.clearAll()
    }
}
