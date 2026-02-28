//
//  NewPasswordView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 18/09/25.
//

import SwiftUI

struct NewPasswordView: View {
    @State private var newPasswordViewModel: NewPasswordViewModel
    
    init(apiEndpoint: URL, verificationCode: String, onSuccess: @escaping () async -> Void){
        newPasswordViewModel = NewPasswordViewModel(
            apiEndpoint: apiEndpoint,
            verificationCode: verificationCode,
            onSuccess: onSuccess,
        )
    }
    
    var body: some View {
        List{
            Section{
                SecureField("Enter the password", text: $newPasswordViewModel.password)
                SecureField("Verify the password", text: $newPasswordViewModel.verifyPassword)
            } header: {
                Text("New password")
            } footer: {
                Text("The password must be between 8 and 32 characters and must contain at least one capital letter, one number, and one special character.")
            }
            
            Section{
                Button{
                    Task{ await newPasswordViewModel.sendNewPassword() }
                } label: {
                    Label("Confirm", systemImage: "checkmark.circle")
                        .frame(maxWidth: .infinity)
                }
                .foregroundStyle(Color.white)
            }
            .listRowBackground(Color.blue)
        }
        .navigationTitle("New password")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .alert("Error", isPresented: $newPasswordViewModel.showErrorBanner){
            Button("Ok") { newPasswordViewModel.hideError() }
            
        } message: {
            if let errorMessage = newPasswordViewModel.errorMessage{
                Text(errorMessage)
            }
        }
    }
}

#Preview {
    let apiEndpoint = URL(string: "\(URLs.backend)/api/Account/ResetPasswordStep3)")!
    let verificationCode = "421953"
    
    NewPasswordView(
        apiEndpoint: apiEndpoint,
        verificationCode: verificationCode,
        onSuccess: {() -> Void in
            print("Fatto")
        }
    )
}
