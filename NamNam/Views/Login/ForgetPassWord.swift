//
//  ForgetPassWord.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 20/02/2026.
//

import SwiftUI

struct ForgotPasswordView: View {
    @ObservedObject var authManager: AuthenticationManager
    @State private var email = ""
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Reset Password")
                    .font(.title)
                    .bold()
                    .padding(.top, 40)
                
                Text("Enter your email to receive a password reset link")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                TextField("Email", text: $email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .textContentType(.emailAddress)
                    .autocapitalization(.none)
                    .keyboardType(.emailAddress)
                    .padding()
                
                if let error = authManager.errorMessage {
                    Text(error)
                        .font(.caption)
                        .foregroundColor(error.contains("sent") ? .green : .red)
                        .multilineTextAlignment(.center)
                }
                
                Button {
                    Task {
                        await authManager.resetPassword(email: email)
                    }
                } label: {
                    Text("Send Reset Link")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(email.isEmpty ? Color.gray : Color.blue)
                        .cornerRadius(10)
                }
                .disabled(email.isEmpty)
                .padding()
                
                Spacer()
            }
            .navigationBarItems(trailing: Button("Close") {
                dismiss()
            })
        }
    }
}
