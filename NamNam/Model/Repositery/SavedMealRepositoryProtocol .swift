//
//  SavedMealRepositoryProtocol .swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//
import Foundation

protocol SavedMealRepositoryProtocol {
    func saveFavorite(meal: Meal)
    func removeFavorite(id: String)
    func isFavorite(id: String) -> Bool
    func fetchFavorites() -> [SavedMeal]
    func scheduleMeal(meal: Meal, date: Date)
    func fetchScheduled() -> [SavedMeal]
    func isScheduled(id: String) -> Bool
    func removeScheduled(id: String)
    func clearAll() 
}
