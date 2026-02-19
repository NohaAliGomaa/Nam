//
//  MealRepository.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 31/12/2025.
//
import Foundation

final class MealRepository: MealRepositoryProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
    }
    
    func searchMeals(query: String) async throws -> [Meal] {
        let response: MealsResponse = try await networkService.request(
            endpoint: .searchByName(query)
        )
        return response.meals ?? []
    }
    
    func getMealDetail(id: String) async throws -> MealDetail? {
        let response: MealDetailResponse = try await networkService.request(
            endpoint: .mealDetail(id: id)
        )
        return response.meals?.first
    }
    
    func getRandomMeal() async throws -> MealDetail? {
        let response: MealDetailResponse = try await networkService.request(
            endpoint: .randomMeal
        )
        return response.meals?.first
    }
    
    func getCategories() async throws -> [Category] {
        let response: CategoriesResponse = try await networkService.request(
            endpoint: .categories
        )
        return response.categories ?? []
    }
    
    func filterByCategory(_ category: String) async throws -> [Meal] {
        let response: MealsResponse = try await networkService.request(
            endpoint: .filterByCategory(category)
        )
        return response.meals ?? []
    }
    
    func filterByArea(_ area: String) async throws -> [Meal] {
        let response: MealsResponse = try await networkService.request(
            endpoint: .filterByArea(area)
        )
        return response.meals ?? []
    }
    
    func listCategories() async throws -> [CategoryItem] {
        let response: CategoryListResponse = try await networkService.request(
            endpoint: .listCategories
        )
        return response.meals ?? []
    }
    
    func listAreas() async throws -> [AreaItem] {
        let response: AreaListResponse = try await networkService.request(
            endpoint: .listAreas
        )
        return response.meals ?? []
    }
    
    func getAllMeals() async throws -> [Meal] {
        // Get all categories first
        let categories = try await listCategories()
        
        // Fetch meals from each category concurrently
        let allMeals = try await withThrowingTaskGroup(of: [Meal].self) { group in
            for category in categories {
                group.addTask {
                    try await self.filterByCategory(category.name)
                }
            }
            
            // Collect all results
            var meals: [Meal] = []
            for try await categoryMeals in group {
                meals.append(contentsOf: categoryMeals)
            }
            return meals
        }
        
        // Remove duplicates (some meals appear in multiple categories)
        let uniqueMeals = Array(Dictionary(grouping: allMeals, by: { $0.id })
            .compactMapValues { $0.first }
            .values)
        
        return uniqueMeals.sorted { $0.name < $1.name }
    }
}

