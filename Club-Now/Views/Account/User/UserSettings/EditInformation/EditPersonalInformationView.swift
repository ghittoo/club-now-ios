//
//  EditInformationView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 19/09/25.
//

import SwiftUI

struct EditPersonalInformationView: View {
    @Binding var path: NavigationPath
    @State private var editPersonalInformationViewModel = EditPersonalInformationViewModel()
    
    var body: some View {
        if editPersonalInformationViewModel.isLoadingInPage{
            ProgressView()
                .task{ await editPersonalInformationViewModel.loadInPage() }

        } else {
            List{
                Section("Personal information"){
                    TextField("Enter your name", text: $editPersonalInformationViewModel.name)
                    TextField("Enter your surname", text: $editPersonalInformationViewModel.surname)
                }
                
                Section(){
                    Button{
                        Task {
                            await editPersonalInformationViewModel.sendInfo(
                                onSuccess: { () -> Void in
                                    //clears this view from the path
                                    path.removeLast()
                                }
                            )
                        }
                    } label: {
                        HStack{
                            if editPersonalInformationViewModel.isLoading{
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
            .navigationTitle("Edit personal information")
            .navigationBarTitleDisplayMode(.inline)
            .listSectionSpacing(12)
            .listStyle(.insetGrouped)
            .contentMargins(.top, 12, for: .scrollContent)
            .alert("Error", isPresented: $editPersonalInformationViewModel.showErrorBanner){
                Button("Ok") { editPersonalInformationViewModel.hideError() }
            } message: {
                if let errorMessage = editPersonalInformationViewModel.errorMessage{
                    Text(errorMessage)
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    
    EditPersonalInformationView(
        path: $path
    )
}
