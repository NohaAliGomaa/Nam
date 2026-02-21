//
//  Category.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 27/12/2025.
//
import Foundation

struct CategoriesResponse: Codable {
    let categories: [Category]?
}

struct Category: Codable, Identifiable,Hashable {
    let idCategory: String
    let strCategory: String
    let strCategoryThumb: String?
    let strCategoryDescription: String?
    
    var id: String { idCategory }
    var name: String { strCategory }
    var thumbnail: String { strCategoryThumb ?? "" }
    var description: String { strCategoryDescription ?? "" }
}
