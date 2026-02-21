//
//  Ingretient.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 27/12/2025.
//
import Foundation
// ✅ ADD THIS - Ingredient Model
struct Ingredient: Identifiable {
    let name: String
    let measure: String
    
    var id: String { name }
    
    // Generate ingredient image URL
    var imageURL: String {
        let formattedName = name.lowercased()
            .trimmingCharacters(in: .whitespaces)
        return "https://www.themealdb.com/images/ingredients/\(formattedName).png"
    }
    
    // Small thumbnail (100x100)
    var thumbnailURL: String {
        let formattedName = name.lowercased()
            .trimmingCharacters(in: .whitespaces)
        return "https://www.themealdb.com/images/ingredients/\(formattedName)-Small.png"
    }
}

