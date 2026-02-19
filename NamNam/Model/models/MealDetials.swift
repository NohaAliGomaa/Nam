//
//  MealDetials.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 27/12/2025.
//
import Foundation

struct MealDetailResponse: Codable {
    let meals: [MealDetail]?
}

struct MealDetail: Codable, Identifiable {
    let idMeal: String
    let strMeal: String
    let strCategory: String?
    let strArea: String?
    let strInstructions: String?
    let strMealThumb: String?
    let strYoutube: String?
    
    // Ingredients (up to 20)
    let strIngredient1: String?
    let strIngredient2: String?
    let strIngredient3: String?
    let strIngredient4: String?
    let strIngredient5: String?
    let strIngredient6: String?
    let strIngredient7: String?
    let strIngredient8: String?
    let strIngredient9: String?
    let strIngredient10: String?
    let strIngredient11: String?
    let strIngredient12: String?
    let strIngredient13: String?
    let strIngredient14: String?
    let strIngredient15: String?
    let strIngredient16: String?
    let strIngredient17: String?
    let strIngredient18: String?
    let strIngredient19: String?
    let strIngredient20: String?
    
    // Measures (up to 20)
    let strMeasure1: String?
    let strMeasure2: String?
    let strMeasure3: String?
    let strMeasure4: String?
    let strMeasure5: String?
    let strMeasure6: String?
    let strMeasure7: String?
    let strMeasure8: String?
    let strMeasure9: String?
    let strMeasure10: String?
    let strMeasure11: String?
    let strMeasure12: String?
    let strMeasure13: String?
    let strMeasure14: String?
    let strMeasure15: String?
    let strMeasure16: String?
    let strMeasure17: String?
    let strMeasure18: String?
    let strMeasure19: String?
    let strMeasure20: String?
    
    var id: String { idMeal }
    var name: String { strMeal }
    var category: String { strCategory ?? "" }
    var area: String { strArea ?? "" }
    var instructions: String { strInstructions ?? "" }
    var thumbnail: String { strMealThumb ?? "" }
    var youtubeURL: String { strYoutube ?? "" }
    
     var ingredients: [Ingredient] {
         let mirror = Mirror(reflecting: self)
         var result: [Ingredient] = []
         
         var ingredientDict: [Int: String] = [:]
         var measureDict: [Int: String] = [:]
         
         for child in mirror.children {
             guard let label = child.label else { continue }
             
             if label.starts(with: "strIngredient"),
                let value = child.value as? String,
                !value.trimmingCharacters(in: .whitespaces).isEmpty {
                 let number = Int(label.replacingOccurrences(of: "strIngredient", with: "")) ?? 0
                 ingredientDict[number] = value
             }
             
             if label.starts(with: "strMeasure"),
                let value = child.value as? String,
                !value.trimmingCharacters(in: .whitespaces).isEmpty {
                 let number = Int(label.replacingOccurrences(of: "strMeasure", with: "")) ?? 0
                 measureDict[number] = value
             }
         }
         
         for i in 1...20 {
             if let name = ingredientDict[i] {
                 let measure = measureDict[i] ?? ""
                 result.append(Ingredient(name: name, measure: measure))
             }
         }
         
         return result
     }
}

