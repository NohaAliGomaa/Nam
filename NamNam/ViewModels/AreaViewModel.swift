//
//  AreaViewModel.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 05/02/2026.
//
import Foundation
@MainActor
final class AreasViewModel: ObservableObject {
    @Published var areas: [AreaItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: MealRepositoryProtocol
    
    init(repository: MealRepositoryProtocol = MealRepository()) {
        self.repository = repository
    }
    
    func loadAreas() {
        Task {
            isLoading = true
            errorMessage = nil
            
            do {
                areas = try await repository.listAreas()
            } catch {
                errorMessage = error.localizedDescription
            }
            
            isLoading = false
        }
    }
}
