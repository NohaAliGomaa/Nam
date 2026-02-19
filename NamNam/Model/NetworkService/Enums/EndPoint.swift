//
//  EndPoint.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 28/12/2025.
//
import Foundation
enum MealEndPoint{
    case searchByName(String)
       case mealDetail(id: String)
       case randomMeal
       case categories
       case filterByCategory(String)
       case filterByArea(String)
       case listCategories
       case listAreas
       
       var path: String {
           switch self {
           case .searchByName:
               return "search.php"
           case .mealDetail:
               return "lookup.php"
           case .randomMeal:
               return "random.php"
           case .categories:
               return "categories.php"
           case .filterByCategory:
               return "filter.php"
           case .filterByArea:
               return "filter.php"
           case .listCategories:
               return "list.php"
           case .listAreas:
               return "list.php"
           }
       }
       
       var queryItems: [URLQueryItem] {
           switch self {
           case .searchByName(let query):
               return [URLQueryItem(name: "s", value: query)]
           case .mealDetail(let id):
               return [URLQueryItem(name: "i", value: id)]
           case .randomMeal:
               return []
           case .categories:
               return []
           case .filterByCategory(let category):
               return [URLQueryItem(name: "c", value: category)]
           case .filterByArea(let area):
               return [URLQueryItem(name: "a", value: area)]
           case .listCategories:
               return [URLQueryItem(name: "c", value: "list")]
           case .listAreas:
               return [URLQueryItem(name: "a", value: "list")]
           }
       }
}
