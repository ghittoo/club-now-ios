//
//  LoginView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct LoginView: View {
    @Environment(AuthManager.self) private var authManager
    @Binding var path: NavigationPath
    @State var loginViewModel = LoginViewModel()

    var body: some View {
        List{
            Section("Email"){
                TextField("Enter your email address", text: $loginViewModel.email)
            }
            
            Section("Password"){
                SecureField("Enter your password", text: $loginViewModel.password)
            }
            
            Section(""){
                Button{
                    Task{ await loginViewModel.login() }
                    
                } label: {
                    HStack{
                        if loginViewModel.isLoading{
                            ProgressView()
                            Text("Login")
                        } else {
                            Label("Login", systemImage: "person.crop.circle")
                        }
                    }
                    .foregroundStyle(Color.white)
                    .frame(maxWidth: .infinity)
                }
                
            }
            .listRowBackground(Color.blue)
            
            Section{
                Button{
                    path.append(AuthNavigation.userRegister)
                } label: {
                    Label("Register", systemImage: "arrow.right.circle")
                        .frame(maxWidth: .infinity)
                }
            }
            
            Section{
                Button{
                    path.append(AuthNavigation.resetPassword)
                } label: {
                    Label("Reset password", systemImage: "lock.rotation")
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .navigationTitle("Login")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .textInputAutocapitalization(.never)
        .alert("Error", isPresented: $loginViewModel.showErrorBanner){
            Button("Ok") { loginViewModel.hideError() }
            
        } message: {
            if let errorMessage = loginViewModel.errorMessage{
                Text(errorMessage)
            }
        }
        .sheet(isPresented: $loginViewModel.showVerificationCodeSheet){
            VerificationCodeView(
                authManager: authManager,
                type: .token(email: loginViewModel.email),
                apiEndpoint: loginViewModel.api_verificationCode,
                resendCode: loginViewModel.login,
                onSuccess: { (_) -> Void in
                    //clears the navigation path
                    path = NavigationPath()
                }
            )
            .interactiveDismissDisabled(true)
        }
        
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    
    LoginView(
        path: $path
    )
    .environment(AuthManager())
}
