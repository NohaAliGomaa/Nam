//
//  Meal.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 27/12/2025.
//
import Foundation

struct MealsResponse: Codable {
    let meals: [Meal]?
}

struct Meal: Codable, Identifiable ,Hashable{
    let idMeal: String
    let strMeal: String
    let strCategory: String?
    let strArea: String?
    let strMealThumb: String?
    
    var id: String { idMeal }
    var name: String { strMeal }
    var category: String { strCategory ?? "" }
    var area: String { strArea ?? "" }
    var thumbnail: String { strMealThumb ?? "" }
}
