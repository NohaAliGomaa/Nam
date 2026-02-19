//
//  ExtensionSavedMeal.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//

extension SavedMeal: MealDisplayable {
    var mealId: String { self.id ?? "" }  
    var displayName: String { self.name ?? "" }
    var displayThumbnail: String? { self.thumbnail }
    var displayCategory: String? { self.category }
    var displayArea: String? { self.area }
}
