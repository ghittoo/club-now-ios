//
//  DeleteAccountView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 19/09/25.
//

import SwiftUI

struct DeleteAccountView: View {
    @Environment(AuthManager.self) private var authManager
    @Binding var path: NavigationPath
    @State private var deleteAccountViewModel = DeleteAccountViewModel()
    
    var body: some View {
        List{
            Section{
                TextField("Enter the new email address", text: $deleteAccountViewModel.delete)
                    .foregroundStyle(.red)
            } header: {
                Text("Type ") +
                Text("Delete").foregroundStyle(Color.red) +
                Text(" to proceed")
            } footer: {
                Text("By proceeding you will delete your account and all your data associated with it permanently. Proceed carefully.")
            }
            
            Section(){
                Button{
                    Task { await deleteAccountViewModel.sendCode() }
                } label: {
                    HStack{
                        if deleteAccountViewModel.isLoading{
                            ProgressView()
                            Text("Confirm")
                        } else {
                            Label("Confirm", systemImage: "person.slash.fill")
                        }
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                }
            }
            .listRowBackground(Color.red)
        }
        .navigationTitle("Edit email")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .textInputAutocapitalization(.never)
        .alert("Error", isPresented: $deleteAccountViewModel.showErrorBanner){
            Button("Ok") { deleteAccountViewModel.hideError() }
        } message: {
            if let errorMessage = deleteAccountViewModel.errorMessage{
                Text(errorMessage)
            }
        }
        .sheet(isPresented: $deleteAccountViewModel.showVerificationCodeSheet){
            VerificationCodeView(
                authManager: authManager,
                type: .delete,
                apiEndpoint: deleteAccountViewModel.api_checkVerificationCode,
                resendCode: deleteAccountViewModel.sendCode,
                onSuccess: { (_) -> Void in
                    //clears this view from the path
                    authManager.deleteAccount()
                    path = NavigationPath()
                }
            )
            .interactiveDismissDisabled(true)
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()

    DeleteAccountView(
        path: $path
    )
    .environment(AuthManager())
}
