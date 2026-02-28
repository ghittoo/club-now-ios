//
//  VerificationCodeView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

import SwiftUI

struct VerificationCodeView: View {
    @Environment(\.dismiss) private var dismiss
    @State var verificationCodeViewModel: VerificationCodeViewModel
    
    init(
        authManager: AuthManager,
        type: VerificationType,
        apiEndpoint: URL,
        resendCode: @escaping () async -> Void,
        onSuccess: @escaping (_ verificationCode: String) async -> Void,
    ){
        verificationCodeViewModel = VerificationCodeViewModel(
            authManager: authManager,
            type: type,
            apiEndpoint: apiEndpoint,
            resendCode: resendCode,
            onSuccess: onSuccess,
        )
    }
    
    var body: some View {
        NavigationStack{
            List{
                Section{
                    TextField(text: $verificationCodeViewModel.verificationCode){
                        Text("Enter the email verification code")
                    }
                    .keyboardType(.numberPad)
                    
                } header: {
                    Text("Email verification code")
                    
                } footer: {
                    Text("Enter the 6-digit verification code we just emailed you, if it doesn't show up in the main inbox it may have ended up in spam folder.")
                }
                
                Section{
                    Button{
                        Task{ await verificationCodeViewModel.authenticate(dismiss: dismiss) }
                        
                    } label: {
                        HStack{
                            if verificationCodeViewModel.isLoading{
                                ProgressView()
                                Text("Verify")
                            } else {
                                Label("Verify", systemImage: "checkmark.circle")
                                    
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                    }
                }
                .listRowBackground(Color.blue)
                
                Section{
                    ResendVerificationCodeButtonView(
                        action: verificationCodeViewModel.resendCode
                    )
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("Email verification code")
            .navigationBarTitleDisplayMode(.inline)
            .listSectionSpacing(12)
            .listStyle(.insetGrouped)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close") { dismiss() }
                }
            }
            .alert("Error", isPresented: $verificationCodeViewModel.showErrorBanner){
                Button("Ok") { verificationCodeViewModel.hideError() }
                
            } message: {
                if let errorMessage = verificationCodeViewModel.errorMessage{
                    Text(errorMessage)
                }
            }
        }
    }
}

#Preview {
    let email = "michele.ghittoni@gmail.com"
    let apiEndpoint = URL(string: "\(URLs.backend)/api/Account/ConfirmAutentication")!
    
    VerificationCodeView(
        authManager: AuthManager(),
        type: .token(email: email),
        apiEndpoint: apiEndpoint,
        resendCode: {() async -> Void in },
        onSuccess: {(_ verificationCode: String) async -> Void in },
    )
}
