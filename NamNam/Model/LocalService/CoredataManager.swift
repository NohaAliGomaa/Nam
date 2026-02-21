//
//  CoredataManager.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//

import CoreData

class CoreDataManager: ObservableObject {
    static let shared = CoreDataManager()
    
    let container: NSPersistentContainer
    
    init() {
        container = NSPersistentContainer(name: "NamNam")
        container.loadPersistentStores { _, error in
            if let error {
                print("CoreData error: \(error)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
    
    var context: NSManagedObjectContext {
        container.viewContext
    }
    
    // MARK: - Favorite
    func saveFavorite(meal: Meal) {
        let saved = SavedMeal(context: context)
        saved.id = meal.idMeal
        saved.name = meal.strMeal
        saved.thumbnail = meal.strMealThumb
        saved.category = meal.strCategory
        saved.area = meal.strArea
        saved.isFavorite = true
        saved.isScheduled = false
        saveContext()
    }
    
    func removeFavorite(id: String) {
        let request: NSFetchRequest<SavedMeal> = SavedMeal.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@ AND isFavorite == true", id)
        if let result = try? context.fetch(request).first {
            context.delete(result)
            saveContext()
        }
    }
    
    func isFavorite(id: String) -> Bool {
        let request: NSFetchRequest<SavedMeal> = SavedMeal.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@ AND isFavorite == true", id)
        return (try? context.fetch(request).first) != nil
    }
    
    func fetchFavorites() -> [SavedMeal] {
        let request: NSFetchRequest<SavedMeal> = SavedMeal.fetchRequest()
        request.predicate = NSPredicate(format: "isFavorite == true")
        return (try? context.fetch(request)) ?? []
    }
    
    // MARK: - Schedule
    func isScheduled(id: String) -> Bool {
        let request: NSFetchRequest<SavedMeal> = SavedMeal.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@ AND isScheduled == true", id)
        return (try? context.fetch(request).first) != nil
    }
    func scheduleeMeal(meal: Meal, date: Date) {
        // check if already exists
        let request: NSFetchRequest<SavedMeal> = SavedMeal.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", meal.idMeal)
        
        let existing = try? context.fetch(request).first
        let saved = existing ?? SavedMeal(context: context)
        
        saved.id = meal.idMeal
        saved.name = meal.strMeal
        saved.thumbnail = meal.strMealThumb
        saved.category = meal.strCategory
        saved.area = meal.strArea
        saved.isScheduled = true
        saved.scheduledDate = date
        saveContext()
    }
    
    func fetchScheduled() -> [SavedMeal] {
        let request: NSFetchRequest<SavedMeal> = SavedMeal.fetchRequest()
        request.predicate = NSPredicate(format: "isScheduled == true")
        request.sortDescriptors = [NSSortDescriptor(key: "scheduledDate", ascending: true)]
        return (try? context.fetch(request)) ?? []
    }
    
    // MARK: - Save
    func saveContext() {
        if context.hasChanges {
            try? context.save()
        }
    }
    func removeScheduled(id: String) {
        let request: NSFetchRequest<SavedMeal> = SavedMeal.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)
        if let result = try? context.fetch(request).first {
            result.isScheduled = false
            result.scheduledDate = nil
            saveContext()
        }
    }
}


// MARK: - Clear All for Current User
extension CoreDataManager {
    
    func clearAllFavorites() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = SavedMeal.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "isFavorite == true")
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        do {
            try context.execute(deleteRequest)
            saveContext()
        } catch {
            print("Failed to clear favorites: \(error)")
        }
    }
    
    func clearAllScheduled() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = SavedMeal.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "isScheduled == true")
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        do {
            try context.execute(deleteRequest)
            saveContext()
        } catch {
            print("Failed to clear scheduled meals: \(error)")
        }
    }
    
    func clearAll() {
        clearAllFavorites()
        clearAllScheduled()
    }
}
