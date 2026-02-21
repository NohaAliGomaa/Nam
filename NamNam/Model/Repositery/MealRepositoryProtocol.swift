//
//  MealRepositoryProtocol.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 31/12/2025.
//
import Foundation

protocol MealRepositoryProtocol {
    func searchMeals(query: String) async throws -> [Meal]
    func getMealDetail(id: String) async throws -> MealDetail?
    func getRandomMeal() async throws -> Meal?
    func getCategories() async throws -> [Category]
    func filterByCategory(_ category: String) async throws -> [Meal]
    func filterByArea(_ area: String) async throws -> [Meal]
    func listCategories() async throws -> [CategoryItem]
    func listAreas() async throws -> [AreaItem]
    func getAllMeals() async throws -> [Meal]
    func getAllMealsPaginated() async throws -> [Meal]
    
}
