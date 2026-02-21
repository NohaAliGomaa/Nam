//
//  AuthenticationManager.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 20/02/2026.
//

import Foundation
import FirebaseAuth
import GoogleSignIn
import FirebaseCore
import UIKit

@MainActor
class AuthenticationManager: ObservableObject {
    
    @Published var user: User?
    @Published var isAuthenticated = false
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var hasCheckedAuth = false
    
    private let auth = Auth.auth()
    private var authStateHandler: AuthStateDidChangeListenerHandle?
    
    struct User: Identifiable {
        let id: String
        let email: String
        let displayName: String?
        let photoURL: String?
    }
    
    init() {
        checkAuthStatus()
        
        self.authStateHandler = Auth.auth().addStateDidChangeListener { [weak self] _, firebaseUser in
            Task { @MainActor in
                if let firebaseUser = firebaseUser {
                    self?.user = User(
                        id: firebaseUser.uid,
                        email: firebaseUser.email ?? "",
                        displayName: firebaseUser.displayName,
                        photoURL: firebaseUser.photoURL?.absoluteString
                    )
                    self?.isAuthenticated = true
                } else {
                    self?.user = nil
                    self?.isAuthenticated = false
                }
                self?.hasCheckedAuth = true
            }
        }
    }
    
    // MARK: - Check Auth Status
    private func checkAuthStatus() {
        if let currentUser = auth.currentUser {
            user = User(
                id: currentUser.uid,
                email: currentUser.email ?? "",
                displayName: currentUser.displayName,
                photoURL: currentUser.photoURL?.absoluteString
            )
            isAuthenticated = true
        } else {
            isAuthenticated = false
        }
        hasCheckedAuth = true
        print("Current user:", auth.currentUser?.uid ?? "nil")
    }
    
    // MARK: - Email/Password Sign Up
    func signUp(email: String, password: String, displayName: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let result = try await auth.createUser(withEmail: email, password: password)
            
            let changeRequest = result.user.createProfileChangeRequest()
            changeRequest.displayName = displayName
            try await changeRequest.commitChanges()
            
            user = User(
                id: result.user.uid,
                email: email,
                displayName: displayName,
                photoURL: nil
            )
            
            isAuthenticated = true
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    // MARK: - Email/Password Sign In
    func signIn(email: String, password: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let result = try await auth.signIn(withEmail: email, password: password)
            
            user = User(
                id: result.user.uid,
                email: result.user.email ?? "",
                displayName: result.user.displayName,
                photoURL: result.user.photoURL?.absoluteString
            )
            
            isAuthenticated = true
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    // MARK: - Google Sign In
    func signInWithGoogle() async {
        isLoading = true
        errorMessage = nil
        
        do {
            guard let clientID = FirebaseApp.app()?.options.clientID else {
                throw NSError(
                    domain: "",
                    code: -1,
                    userInfo: [NSLocalizedDescriptionKey: "No client ID found"]
                )
            }
            
            let config = GIDConfiguration(clientID: clientID)
            GIDSignIn.sharedInstance.configuration = config
            
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let rootViewController = windowScene.windows.first?.rootViewController else {
                throw NSError(
                    domain: "",
                    code: -1,
                    userInfo: [NSLocalizedDescriptionKey: "No root view controller"]
                )
            }
            
            let result = try await GIDSignIn.sharedInstance.signIn(
                withPresenting: rootViewController
            )
            
            let googleUser = result.user
            
            guard let idToken = googleUser.idToken?.tokenString else {
                throw NSError(
                    domain: "",
                    code: -1,
                    userInfo: [NSLocalizedDescriptionKey: "No ID token"]
                )
            }
            
            let accessToken = googleUser.accessToken.tokenString
            
            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: accessToken
            )
            
            let authResult = try await auth.signIn(with: credential)
            
            user = User(
                id: authResult.user.uid,
                email: authResult.user.email ?? "",
                displayName: authResult.user.displayName,
                photoURL: authResult.user.photoURL?.absoluteString
            )
            
            isAuthenticated = true
            
        } catch {
            errorMessage = "Google Sign-In failed: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    // MARK: - Sign Out
    func signOut() {
        do {
            try auth.signOut()
            GIDSignIn.sharedInstance.signOut()
            user = nil
            isAuthenticated = false
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Reset Password
    func resetPassword(email: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            try await auth.sendPasswordReset(withEmail: email)
            errorMessage = "Password reset email sent. Check your inbox."
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    // MARK: - Delete Account
    func deleteAccount() async {
        guard let currentUser = auth.currentUser else {
            errorMessage = "No user signed in"
            return
        }
        
        isLoading = true
        
        do {
            try await currentUser.delete()
            GIDSignIn.sharedInstance.signOut()
            user = nil
            isAuthenticated = false
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
