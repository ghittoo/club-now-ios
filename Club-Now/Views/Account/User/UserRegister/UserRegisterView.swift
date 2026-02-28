//
//  UserRegisterView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/09/25.
//

import SwiftUI

struct UserRegisterView: View {
    @Environment(AuthManager.self) private var authManager
    @Binding var path: NavigationPath
    @State private var userRegisterViewModel = UserRegisterViewModel()
        
    var body: some View {
        List{
            Section("Email"){
                TextField("Enter your email address", text: $userRegisterViewModel.email)
                TextField("Verify your email address", text: $userRegisterViewModel.verifyEmail)
            }
            
            Section{
                SecureField("Enter your password", text: $userRegisterViewModel.password)
                SecureField("Verify your password", text: $userRegisterViewModel.verifyPassword)
            } header: {
                Text("Password")
            } footer: {
                Text("The password must be between 8 and 32 characters and must contain at least one capital letter, one number, and one special character.")
            }
            
            Section("Information"){
                TextField("Enter your name", text: $userRegisterViewModel.name)
                TextField("Enter your surname", text: $userRegisterViewModel.surname)
                
                Picker("Select your gender", selection: $userRegisterViewModel.gender){
                    ForEach(Array(genderDictionary.values)){ option in
                        Text(option.name).tag(option.id)
                    }
                }
                .pickerStyle(.menu)
            }
            
            Section{
                DatePicker(selection: $userRegisterViewModel.date, displayedComponents: .date){
                    Text("Date of birth")
                }
            }
            
            Section{
                Toggle(isOn: $userRegisterViewModel.terms){
                    Text("Accept terms and conditions")
                }
            }
            
            Section{
                Button{
                    Task{ await userRegisterViewModel.register() }
                } label: {
                    HStack{
                        if userRegisterViewModel.isLoading{
                            ProgressView()
                            Text("Register")
                        } else {
                            Label("Register", systemImage: "arrow.right.circle")
                        }
                    }
                    .foregroundStyle(Color.white)
                    .frame(maxWidth: .infinity)
                    
                }
            }
            .foregroundStyle(.white)
            .listRowBackground(Color.blue)
        }
        .navigationTitle("Register")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .textInputAutocapitalization(.never)
        .alert("Error", isPresented: $userRegisterViewModel.showErrorBanner){
            Button("Ok") { userRegisterViewModel.hideError() }
            
        } message: {
            if let errorMessage = userRegisterViewModel.errorMessage{
                Text(errorMessage)
            }
        }
        .sheet(isPresented: $userRegisterViewModel.showVerificationCodeSheet){
            VerificationCodeView(
                authManager: authManager,
                type: .token(email: userRegisterViewModel.email),
                apiEndpoint: userRegisterViewModel.api_verificationCode,
                resendCode: userRegisterViewModel.register,
                onSuccess: { (_) -> Void in
                    path.append(UserNavigation.setProfilePicture)
                }
            )
            .interactiveDismissDisabled(true)
        }

    }
}

#Preview {
    @Previewable @State var path = NavigationPath()

    UserRegisterView(path: $path)
        .environment(AuthManager())
}
