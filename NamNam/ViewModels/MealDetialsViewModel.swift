//
//  MealDetialsViewModel.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 23/01/2026.
//
import Foundation

@MainActor
final class MealDetailViewModel: ObservableObject {
    @Published var meal: MealDetail?
    @Published var randomMeal: Meal?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: MealRepositoryProtocol
    
    init(repository: MealRepositoryProtocol = MealRepository()) {
        self.repository = repository
    }
    
    func loadMealDetail(id: String) {
        Task {
            isLoading = true
            errorMessage = nil
            
            do {
                meal = try await repository.getMealDetail(id: id)
                if meal == nil {
                    errorMessage = "Meal not found"
                }
            } catch {
                errorMessage = error.localizedDescription
            }
            
            isLoading = false
        }
    }
    
    @MainActor
    func loadRandomMeal() async {
        isLoading = true
        errorMessage = nil
        
        do {
            randomMeal = try await repository.getRandomMeal()
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
