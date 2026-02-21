//
//  SavedMealViewModel.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//

import Foundation
import SwiftUI
import FirebaseFirestore

@MainActor
final class SavedMealViewModel: ObservableObject {
    @Published var favorites: [SavedMeal] = []
    @Published var scheduled: [SavedMeal] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: SavedMealRepositoryProtocol
    private let db = Firestore.firestore()
     var userId: String?  // Current logged-in user
    
    init(repository: SavedMealRepositoryProtocol = SavedMealRepository()) {
        self.repository = repository
    }
    
    // MARK: - Set/Clear User
    @MainActor
        func setUser(_ id: String) {
            guard userId != id else { return }
            userId = id
            Task.detached { [weak self] in
                await self?.syncWithFirebase()
                await self?.clearLocalData()
            }
        }
    
    func clearUser() {
        self.userId = nil
        clearLocalData()
    }
    
    private func clearLocalData() {
        favorites = []
        scheduled = []
        repository.clearAll() // Make sure repository clears all local data
    }
    
    private var isGuest: Bool { userId == nil }
    
    // MARK: - Favorites
    
    func isFavorite(id: String) -> Bool {
        guard !isGuest else { return false }
        return repository.isFavorite(id: id)
    }

    func toggleFavorite(meal: Meal) {
        guard !isGuest else { return }
        
        if repository.isFavorite(id: meal.idMeal) {
            repository.removeFavorite(id: meal.idMeal)
            removeFavoriteFromFirebase(mealId: meal.idMeal)
        } else {
            repository.saveFavorite(meal: meal)
            saveFavoriteToFirebase(meal: meal)
        }
        fetchFavorites()
    }
    
    func fetchFavorites() {
        guard !isGuest else { favorites = []; return }
        favorites = repository.fetchFavorites()
    }
    
    // MARK: - Scheduled
    
    func scheduleMeal(meal: Meal, date: Date) {
        guard !isGuest else { return }
        repository.scheduleMeal(meal: meal, date: date)
        saveScheduledToFirebase(meal: meal, date: date)
        fetchScheduled()
    }
    
    func fetchScheduled() {
        guard !isGuest else { scheduled = []; return }
        
        let allScheduled = repository.fetchScheduled()
        let today = Calendar.current.startOfDay(for: Date())
        var validMeals: [SavedMeal] = []
        
        for meal in allScheduled {
            guard let date = meal.scheduledDate else { continue }
            let mealDate = Calendar.current.startOfDay(for: date)
            if mealDate >= today {
                validMeals.append(meal)
            } else {
                repository.removeScheduled(id: meal.mealId) // remove expired
            }
        }
        scheduled = validMeals
    }
    
    func isScheduled(id: String) -> Bool {
        guard !isGuest else { return false }
        return repository.isScheduled(id: id)
    }
    
    func removeScheduled(id: String) {
        guard !isGuest else { return }
        repository.removeScheduled(id: id)
        removeScheduledFromFirebase(mealId: id)
        NotificationManager.shared.cancelNotification(mealId: id)
        fetchScheduled()
    }
    
    // MARK: - Firebase Sync
    
    private func syncWithFirebase() {
        guard userId != nil else { return }
        Task {
            isLoading = true
            await fetchFavoritesFromFirebase()
            await fetchScheduledFromFirebase()
            isLoading = false
        }
    }
    
    // MARK: - Favorites Firebase
    
    private func saveFavoriteToFirebase(meal: Meal) {
        guard let userId = userId else { return }
        Task {
            do {
                let savedMeal: [String: Any] = [
                    "idMeal": meal.idMeal,
                    "strMeal": meal.strMeal,
                    "strCategory": meal.strCategory ?? "",
                    "strArea": meal.strArea ?? "",
                    "strMealThumb": meal.strMealThumb ?? "",
                    "savedAt": Timestamp(date: Date())
                ]
                
                try await db.collection("users")
                    .document(userId)
                    .collection("favorites")
                    .document(meal.idMeal)
                    .setData(savedMeal)
            } catch {
                errorMessage = "Failed to save favorite: \(error.localizedDescription)"
            }
        }
    }
    
    private func removeFavoriteFromFirebase(mealId: String) {
        guard let userId = userId else { return }
        Task {
            do {
                try await db.collection("users")
                    .document(userId)
                    .collection("favorites")
                    .document(mealId)
                    .delete()
            } catch {
                errorMessage = "Failed to remove favorite: \(error.localizedDescription)"
            }
        }
    }
    
    private func fetchFavoritesFromFirebase() async {
        guard let userId = userId else { return }
        do {
            let snapshot = try await db.collection("users")
                .document(userId)
                .collection("favorites")
                .getDocuments()
            
            for doc in snapshot.documents {
                let data = doc.data()
                guard let idMeal = data["idMeal"] as? String,
                      let strMeal = data["strMeal"] as? String
                else { continue }
                
                // Save locally if not exists
                if !repository.isFavorite(id: idMeal) {
                    let meal = Meal(
                        idMeal: idMeal,
                        strMeal: strMeal,
                        strCategory: data["strCategory"] as? String,
                        strArea: data["strArea"] as? String,
                        strMealThumb: data["strMealThumb"] as? String
                    )
                    repository.saveFavorite(meal: meal)
                }
            }
            fetchFavorites()
        } catch {
            errorMessage = "Failed to fetch favorites: \(error.localizedDescription)"
        }
    }
    
    // MARK: - Scheduled Firebase
    
    private func saveScheduledToFirebase(meal: Meal, date: Date) {
        guard let userId = userId else { return }
        Task {
            do {
                let scheduledMeal: [String: Any] = [
                    "idMeal": meal.idMeal,
                    "strMeal": meal.strMeal,
                    "strCategory": meal.strCategory ?? "",
                    "strArea": meal.strArea ?? "",
                    "strMealThumb": meal.strMealThumb ?? "",
                    "scheduledDate": Timestamp(date: date),
                    "createdAt": Timestamp(date: Date())
                ]
                try await db.collection("users")
                    .document(userId)
                    .collection("scheduled")
                    .document(meal.idMeal)
                    .setData(scheduledMeal)
            } catch {
                errorMessage = "Failed to save scheduled meal: \(error.localizedDescription)"
            }
        }
    }
    
    private func removeScheduledFromFirebase(mealId: String) {
        guard let userId = userId else { return }
        Task {
            do {
                try await db.collection("users")
                    .document(userId)
                    .collection("scheduled")
                    .document(mealId)
                    .delete()
            } catch {
                errorMessage = "Failed to remove scheduled meal: \(error.localizedDescription)"
            }
        }
    }
    
    private func fetchScheduledFromFirebase() async {
        guard let userId = userId else { return }
        do {
            let snapshot = try await db.collection("users")
                .document(userId)
                .collection("scheduled")
                .getDocuments()
            
            let localScheduled = repository.fetchScheduled()
            let localIds = localScheduled.map { $0.mealId }
            
            for doc in snapshot.documents {
                let data = doc.data()
                guard let idMeal = data["idMeal"] as? String,
                      let strMeal = data["strMeal"] as? String,
                      let timestamp = data["scheduledDate"] as? Timestamp
                else { continue }
                
                if !localIds.contains(idMeal) {
                    let meal = Meal(
                        idMeal: idMeal,
                        strMeal: strMeal,
                        strCategory: data["strCategory"] as? String,
                        strArea: data["strArea"] as? String,
                        strMealThumb: data["strMealThumb"] as? String
                    )
                    repository.scheduleMeal(meal: meal, date: timestamp.dateValue())
                }
            }
            fetchScheduled()
        } catch {
            errorMessage = "Failed to fetch scheduled meals: \(error.localizedDescription)"
        }
    }
}
