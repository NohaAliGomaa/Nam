import SwiftUI

struct ProfileTabView: View {
    
    @EnvironmentObject var authManager: AuthenticationManager
    @EnvironmentObject var savedViewModel: SavedMealViewModel
    @State private var showDeleteConfirmation = false
    
    private var user: AuthenticationManager.User? {
        authManager.user
    }
    
    private var isGuest: Bool {
        authManager.user == nil
    }
    
    var body: some View {
        NavigationView {
            List {
                
                // MARK: - User Info Section
                Section {
                    HStack(spacing: 16) {
                        if let photoURL = authManager.user?.photoURL,
                           let url = URL(string: photoURL) {
                            
                            AsyncImage(url: url) { image in
                                image.resizable().scaledToFill()
                            } placeholder: {
                                Image(systemName: "person.circle.fill")
                                    .resizable()
                                    .foregroundColor(.gray)
                            }
                            .frame(width: 60, height: 60)
                            .clipShape(Circle())
                            
                        } else {
                            Image(systemName: "person.circle.fill")
                                .resizable()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.gray)
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(isGuest ? "Guest User" : (user?.displayName  ?? "User"))
                                .font(.headline)
                            
                            if !isGuest {
                                Text(authManager.user?.email ?? "")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                // MARK: - App Section
                Section("App") {
                    NavigationLink {
                        FavoritesView()
                    } label: {
                        HStack {
                            Image(systemName: "heart.fill").foregroundColor(.red)
                            Text("Saved Meals")
                        }
                    }
                    
                    NavigationLink {
                        NotificationsSettingsView()
                    } label: {
                        HStack {
                            Image(systemName: "bell.fill").foregroundColor(.orange)
                            Text("Notifications")
                        }
                    }
                }
                
                // MARK: - Account Section
                Section {
                    if isGuest {
                        NavigationLink {
                            // Pass a closure to run after successful login
                            SignInView(onSignInSuccess: {
                                if let uid = authManager.user?.id {
                                    savedViewModel.setUser(uid) // Load user's favorites & scheduled
                                }
                            })
                        } label: {
                            HStack {
                                Image(systemName: "arrow.right.circle")
                                Text("Sign In")
                            }
                        }
                        .foregroundColor(.green)
                        
                    } else {
                        Button {
                            authManager.signOut()
                            savedViewModel.clearUser() // Clear local meals for this user
                        } label: {
                            HStack {
                                Image(systemName: "arrow.right.square")
                                Text("Sign Out")
                            }
                        }
                        .foregroundColor(.green)
                        
                        Button {
                            showDeleteConfirmation = true
                        } label: {
                            HStack {
                                Image(systemName: "trash")
                                Text("Delete Account")
                            }
                        }
                        .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Profile")
            .alert("Delete Account", isPresented: $showDeleteConfirmation) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    Task {
                        await authManager.deleteAccount()
                        savedViewModel.clearUser() // Clear local meals for deleted user
                    }
                }
            } message: {
                Text("Are you sure you want to delete your account? This action cannot be undone and will remove all your saved meals.")
            }
        }
    }
}

// MARK: - Notifications View
struct NotificationsSettingsView: View {
    var body: some View {
        List {
            Toggle("Daily Meal Suggestions", isOn: .constant(true))
            Toggle("New Recipe Alerts", isOn: .constant(false))
        }
        .navigationTitle("Notifications")
    }
}
