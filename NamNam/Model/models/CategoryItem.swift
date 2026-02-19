//
//  CategoryItem.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 23/01/2026.
//

import Foundation

struct CategoryListResponse: Codable {
    let meals: [CategoryItem]?
}

struct CategoryItem: Codable, Identifiable {
    let strCategory: String
    
    var id: String { strCategory }
    var name: String { strCategory }
    
    // Local image name mapping
    var imageName: String {
        switch strCategory.lowercased() {
        case "beef": return "category_beef"
        case "breakfast": return "category_breakfast"
        case "chicken": return "category_chicken"
        case "dessert": return "category_dessert"
        case "goat": return "category_goat"
        case "lamb": return "category_lamb"
        case "miscellaneous": return "category_miscellaneous"
        case "pasta": return "category_pasta"
        case "pork": return "category_pork"
        case "seafood": return "category_seafood"
        case "side": return "category_side"
        case "starter": return "category_starter"
        case "vegan": return "category_vegan"
        case "vegetarian": return "category_vegetarian"
        default: return "category_placeholder"
        }
    }
}
