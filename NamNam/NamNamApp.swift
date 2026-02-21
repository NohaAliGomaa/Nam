import SwiftUI
import FirebaseAuth
import FirebaseCore
import GoogleSignIn
import Kingfisher

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        FirebaseApp.configure()
        return true
    }
}

@main
struct NamNamApp: App {
    @StateObject private var savedViewModel = SavedMealViewModel()
    @StateObject private var authManager = AuthenticationManager()
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    // ✅ Persists across app launches automatically
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    init() {
        KingfisherManager.shared.cache.memoryStorage.config.totalCostLimit = 50 * 1024 * 1024
        KingfisherManager.shared.cache.memoryStorage.config.countLimit = 20
        NotificationManager.shared.requestPermission()
    }

    var body: some Scene {
        WindowGroup {
            if !hasSeenOnboarding {
                // ✅ Show onboarding first, only once ever
                OnboardingView(hasSeenOnboarding: $hasSeenOnboarding)

            } else if !authManager.hasCheckedAuth {
                ProgressView()

            } else if authManager.isAuthenticated {
                ContentView()
                    .environmentObject(savedViewModel)
                    .environmentObject(authManager)
                    .onAppear {
                        if let userId = authManager.user?.id,
                           savedViewModel.userId != userId {
                            savedViewModel.setUser(userId)
                        }
                    }
                    .onChange(of: authManager.isAuthenticated) { _, newValue in
                        if !newValue {
                            savedViewModel.clearUser()
                        } else if let userId = authManager.user?.id,
                                  savedViewModel.userId != userId {
                            savedViewModel.setUser(userId)
                        }
                    }

            } else {
                NavigationStack {
                    SignInView()
                }
                .tint(.green)
                .environmentObject(authManager)
            }
        }
    }
}
