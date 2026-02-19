//
//  ExtensionMeal.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//

extension Meal: MealDisplayable {
    var mealId: String { idMeal } 
    var displayName: String { strMeal }
    var displayThumbnail: String? { strMealThumb }
    var displayCategory: String? { strCategory }
    var displayArea: String? { strArea }
}
