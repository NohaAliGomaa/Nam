import Foundation

@MainActor
final class MealsViewModel: ObservableObject {
    @Published var meals: [Meal] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repository: MealRepositoryProtocol
    private var currentTask: Task<Void, Never>?

    init(repository: MealRepositoryProtocol = MealRepository()) {
        self.repository = repository
    }

    // ✅ Fast — single API call, used in Home preview (5 meals)
    func loadAllMeals() {
        guard meals.isEmpty else { return }
        currentTask?.cancel()
        currentTask = Task {
            isLoading = true
            do {
                meals = try await repository.getAllMeals()
            } catch {
                if !Task.isCancelled {
                    errorMessage = error.localizedDescription
                }
            }
            isLoading = false
        }
    }

    // ✅ Full load — used only in AllMealsView when user taps "See All"
    func loadAllMealsFull() {
        guard meals.isEmpty else { return }
        currentTask?.cancel()
        currentTask = Task {
            isLoading = true
            do {
                meals = try await repository.getAllMealsPaginated()
            } catch {
                if !Task.isCancelled {
                    errorMessage = error.localizedDescription
                }
            }
            isLoading = false
        }
    }

    func loadPreviewMeals() {
        guard meals.isEmpty else { return }
        Task {
            isLoading = true
            do {
                let allMeals = try await repository.getAllMeals()
                meals = Array(allMeals.prefix(5))
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }

    func searchMeals(query: String) {
        guard !query.isEmpty else { return }
        currentTask?.cancel()
        currentTask = Task {
            isLoading = true
            errorMessage = nil
            do {
                meals = try await repository.searchMeals(query: query)
                if meals.isEmpty {
                    errorMessage = "No meals found"
                }
            } catch {
                if !Task.isCancelled {
                    errorMessage = error.localizedDescription
                    meals = []
                }
            }
            isLoading = false
        }
    }

    func loadMealsByCategory(_ category: String) {
        currentTask?.cancel()
        currentTask = Task {
            isLoading = true
            errorMessage = nil
            do {
                meals = try await repository.filterByCategory(category)
            } catch {
                if !Task.isCancelled {
                    errorMessage = error.localizedDescription
                    meals = []
                }
            }
            isLoading = false
        }
    }

    func loadMealsByArea(_ area: String) {
        currentTask?.cancel()
        currentTask = Task {
            isLoading = true
            errorMessage = nil
            do {
                meals = try await repository.filterByArea(area)
            } catch {
                if !Task.isCancelled {
                    errorMessage = error.localizedDescription
                    meals = []
                }
            }
            isLoading = false
        }
    }

    func cancelAll() {
        currentTask?.cancel()
//        meals = []
    }
}
