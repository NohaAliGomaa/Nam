//
//  MealDisplayable.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//

protocol MealDisplayable {
    var mealId: String { get }
    var displayName: String { get }
    var displayThumbnail: String? { get }
    var displayCategory: String? { get }
    var displayArea: String? { get }
}
