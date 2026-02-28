//
//  ResetPasswordView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 18/09/25.
//

import SwiftUI

struct ResetPasswordView: View {
    @Environment(AuthManager.self) private var authManager
    @Binding var path: NavigationPath
    @State var resetPasswordViewModel = ResetPasswordViewModel()
    
    var body: some View {
        if resetPasswordViewModel.step == 1{
            List{
                Section{
                    TextField("Enter your email address", text: $resetPasswordViewModel.email)
                } header: {
                    Text("Email")
                } footer: {
                    Text("Enter the email address you registered with.")
                }
                
                Section{
                    Button{
                        Task { await resetPasswordViewModel.sendVerificationCode() }
                    } label: {
                        HStack{
                            if resetPasswordViewModel.isLoading{
                                ProgressView()
                                Text("Continue")
                                
                            } else {
                                Label("Continue", systemImage: "checkmark.circle")
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(Color.white)
                    }
                }
                .listRowBackground(Color.blue)
                
            }
            .listRowBackground(Color.blue)
            .navigationTitle("Reset password")
            .navigationBarTitleDisplayMode(.inline)
            .listSectionSpacing(12)
            .listStyle(.insetGrouped)
            .contentMargins(.top, 12, for: .scrollContent)
            .alert("Error", isPresented: $resetPasswordViewModel.showErrorBanner){
                Button("Ok") { resetPasswordViewModel.hideError() }
                
            } message: {
                if let errorMessage = resetPasswordViewModel.errorMessage{
                    Text(errorMessage)
                }
            }
            .sheet(isPresented: $resetPasswordViewModel.showVerificationCodeSheet){
                VerificationCodeView(
                    authManager: authManager,
                    type: .token(email: resetPasswordViewModel.email),
                    apiEndpoint: resetPasswordViewModel.api_checkVerificationCode,
                    resendCode: resetPasswordViewModel.sendVerificationCode,
                    onSuccess: { (verificationCode) -> Void in
                        resetPasswordViewModel.verificationCode = verificationCode
                        resetPasswordViewModel.step = 2
                    }
                )
                .interactiveDismissDisabled(true)
            }
                
        } else if resetPasswordViewModel.step == 2{
            NewPasswordView(
                apiEndpoint: resetPasswordViewModel.api_newPassword,
                verificationCode: resetPasswordViewModel.verificationCode,
                onSuccess: { () -> Void in
                    //clears the navigation path
                    path = NavigationPath()
                }
            )
            
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()

    ResetPasswordView(
        path: $path
    )
    .environment(AuthManager())
}
