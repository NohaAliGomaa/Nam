//
//  CategoryViewModel.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 05/02/2026.
//
import Foundation

@MainActor
final class CategoriesViewModel: ObservableObject {
    @Published var categories: [Category] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: MealRepositoryProtocol
    
    init(repository: MealRepositoryProtocol = MealRepository()) {
        self.repository = repository
    }
    
    func loadCategories() {
        Task {
            isLoading = true
            errorMessage = nil
            
            do {
                categories = try await repository.getCategories()
            } catch {
                errorMessage = error.localizedDescription
            }
            
            isLoading = false
        }
    }
}
