//
//  EditEmailView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 19/09/25.
//

import SwiftUI

struct EditEmailView: View {
    @Environment(AuthManager.self) private var authManager
    @Binding var path: NavigationPath
    @State private var editEmailViewModel = EditEmailViewModel()
    
    var body: some View {
        List{
            Section("Email"){
                TextField("Enter the new email address", text: $editEmailViewModel.email)
                TextField("Verify the new email address", text: $editEmailViewModel.verifyEmail)
            }
            
            Section(){
                Button{
                    Task { await editEmailViewModel.sendNewEmail() }
                } label: {
                    HStack{
                        if editEmailViewModel.isLoading{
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
        .navigationTitle("Edit email")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .textInputAutocapitalization(.never)
        .alert("Error", isPresented: $editEmailViewModel.showErrorBanner){
            Button("Ok") { editEmailViewModel.hideError() }
        } message: {
            if let errorMessage = editEmailViewModel.errorMessage{
                Text(errorMessage)
            }
        }
        .sheet(isPresented: $editEmailViewModel.showVerificationCodeSheet){
            VerificationCodeView(
                authManager: authManager,
                type: .check,
                apiEndpoint: editEmailViewModel.api_checkVerificationCode,
                resendCode: editEmailViewModel.sendNewEmail,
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

    EditEmailView(
        path: $path
    )
    .environment(AuthManager())
}
