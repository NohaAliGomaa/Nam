//
//  MealsViewModel.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 23/01/2026.
//

import Foundation

@MainActor
final class MealsViewModel: ObservableObject {
    @Published var meals: [Meal] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: MealRepositoryProtocol
    private var currentTask: Task<Void, Never>?
    
    init(repository: MealRepositoryProtocol = MealRepository()) {
        self.repository = repository
    }
    func loadPreviewMeals() {
        guard meals.isEmpty else { return }
        Task {
            isLoading = true
            do {
                let allMeals = try await repository.getAllMeals()
                meals = Array(allMeals.prefix(5)) // take only first 5
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
    func searchMeals(query: String) {
        guard !query.isEmpty else { return }
        
        Task {
            isLoading = true
            errorMessage = nil
            
            do {
                meals = try await repository.searchMeals(query: query)
                if meals.isEmpty {
                    errorMessage = "No meals found"
                }
            } catch {
                errorMessage = error.localizedDescription
                meals = []
            }
            
            isLoading = false
        }
    }
    
    func loadMealsByCategory(_ category: String) {
        Task {
            isLoading = true
            errorMessage = nil
            
            do {
                meals = try await repository.filterByCategory(category)
            } catch {
                errorMessage = error.localizedDescription
                meals = []
            }
            
            isLoading = false
        }
    }
    
    func loadMealsByArea(_ area: String) {
        Task {
            isLoading = true
            errorMessage = nil
            
            do {
                meals = try await repository.filterByArea(area)
            } catch {
                errorMessage = error.localizedDescription
                meals = []
            }
            
            isLoading = false
        }
    }
    
    func loadAllMeals() {
        guard meals.isEmpty else { return }
        currentTask?.cancel()  // cancel previous
        currentTask = Task {
            isLoading = true
            do {
                meals = try await repository.getAllMeals()
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
   
    func cancelAll() {
        meals = []
    }

}

