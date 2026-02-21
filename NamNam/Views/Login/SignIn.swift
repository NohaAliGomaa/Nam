import SwiftUI
import GoogleSignIn

struct SignInView: View {
    @EnvironmentObject var authManager: AuthenticationManager
      @EnvironmentObject var savedViewModel: SavedMealViewModel
      @Environment(\.dismiss) private var dismiss

      // ✅ Add this closure
      var onSignInSuccess: (() -> Void)? = nil

      @State private var email = ""
      @State private var password = ""
      @State private var showPassword = false
      @State private var showForgotPassword = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // MARK: - Logo / Welcome
                Text("Welcome Back")
                    .font(.largeTitle).bold()
                    .padding(.top, 40)
                    .foregroundColor(.green)
                
                Text("Sign in to continue")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.bottom, 20)
                
                // MARK: - Email Field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Email").font(.subheadline).foregroundColor(.green)
                    TextField("Enter your email", text: $email)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .textContentType(.emailAddress)
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                }
                
                // MARK: - Password Field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Password").font(.subheadline).foregroundColor(.green)
                    HStack {
                        if showPassword {
                            TextField("Enter password", text: $password)
                        } else {
                            SecureField("Enter password", text: $password)
                        }
                        Button {
                            showPassword.toggle()
                        } label: {
                            Image(systemName: showPassword ? "eye.slash" : "eye").foregroundColor(.gray)
                        }
                    }
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .textContentType(.password)
                }
                
                // MARK: - Forgot Password
                HStack {
                    Spacer()
                    Button("Forgot Password?") { showForgotPassword = true }
                        .font(.subheadline)
                        .foregroundColor(.green)
                }
                
                // MARK: - Error Message
                if let error = authManager.errorMessage {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                
                // MARK: - Sign In Button
                Button {
                    signInTapped()
                } label: {
                    if authManager.isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Text("Sign In").font(.headline).foregroundColor(.white)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(isFormValid ? Color.blue : Color.gray)
                .cornerRadius(10)
                .disabled(!isFormValid || authManager.isLoading)
                
                // MARK: - Divider
                HStack {
                    Rectangle().frame(height: 1).foregroundColor(.gray.opacity(0.3))
                    Text("OR").font(.caption).foregroundColor(.gray)
                    Rectangle().frame(height: 1).foregroundColor(.gray.opacity(0.3))
                }
                .padding(.vertical)
                
                // MARK: - Continue as Guest
                Button {
                    continueAsGuest()
                } label: {
                    Text("Continue as Guest")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.green)
                        .cornerRadius(10)
                }
                .padding(.top, 10)
                
                // MARK: - Sign Up Link
                HStack {
                    Text("Don't have an account?").foregroundColor(.gray)
                    NavigationLink("Sign Up") { SignUpView() }
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                }
                .padding(.top)
            }
            .padding()
        }
        .sheet(isPresented: $showForgotPassword) {
            ForgotPasswordView(authManager: authManager)
        }
    }
    
    // MARK: - Form Validation
    private var isFormValid: Bool {
        !email.isEmpty && !password.isEmpty
    }
    
    // MARK: - Actions
   
    private func signInTapped() {
        Task {
            await authManager.signIn(email: email, password: password)

            if authManager.isAuthenticated, let uid = authManager.user?.id {
                savedViewModel.setUser(uid)
                
                // Call the closure if provided
                onSignInSuccess?()

                // Dismiss the view
                dismiss()
            }
        }
    }
    
  
    private func googleSignInTapped() {
        Task {
            await authManager.signInWithGoogle()
            if authManager.isAuthenticated, let uid = authManager.user?.id {
                savedViewModel.setUser(uid)
                onSignInSuccess?()
                dismiss()
            }
        }
    }
    
    private func continueAsGuest() {
        authManager.isAuthenticated = true
    }
}
