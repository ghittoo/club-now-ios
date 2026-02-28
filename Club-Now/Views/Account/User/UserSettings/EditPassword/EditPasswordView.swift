//
//  EditPasswordView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 19/09/25.
//

import SwiftUI

struct EditPasswordView: View {
    @Environment(AuthManager.self) private var authManager
    @Binding var path: NavigationPath
    @State private var editPasswordViewModel = EditPasswordViewModel()
    
    var body: some View {
        List{
            Section("Password"){
                SecureField("Enter the new password", text: $editPasswordViewModel.newPassword)
                SecureField("Verify the new password", text: $editPasswordViewModel.verifyNewPassword)
            }
            
            Section(){
                Button{
                    Task { await editPasswordViewModel.sendNewPassword() }
                } label: {
                    HStack{
                        if editPasswordViewModel.isLoading{
                            ProgressView()
                            Text("Confirm")
                        } else {
                            Label("Confirm", systemImage: "checkmark.circle")
                        }
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                }
            }
            .listRowBackground(Color.blue)
        }
        .navigationTitle("Edit password")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .alert("Error", isPresented: $editPasswordViewModel.showErrorBanner){
            Button("Ok") { editPasswordViewModel.hideError() }
        } message: {
            if let errorMessage = editPasswordViewModel.errorMessage{
                Text(errorMessage)
            }
        }
        .sheet(isPresented: $editPasswordViewModel.showVerificationCodeSheet){
            VerificationCodeView(
                authManager: authManager,
                type: .check,
                apiEndpoint: editPasswordViewModel.api_checkVerificationCode,
                resendCode: editPasswordViewModel.sendNewPassword,
                onSuccess: { (_) -> Void in
                    //clears this view from the path
                    path.removeLast()
                }
            )
            .interactiveDismissDisabled(true)
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    
    EditPasswordView(
        path: $path
    )
    .environment(AuthManager())
}
