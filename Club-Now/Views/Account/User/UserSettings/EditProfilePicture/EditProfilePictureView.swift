//
//  EditProfilePicture.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/09/25.
//

import SwiftUI
import _PhotosUI_SwiftUI

struct EditProfilePictureView: View {
    @Binding var path: NavigationPath
    @State private var editProfilePictureViewModel = EditProfilePictureViewModel()
    
    var body: some View {
        if editProfilePictureViewModel.isLoadingInPage{
            ProgressView()
                .task{ await editProfilePictureViewModel.loadInPage() }
        } else {
            List {
                Section{
                    AccountImage(content: {
                        Group{
                            if let imageData = editProfilePictureViewModel.image,
                               let uiImage = UIImage(data: imageData)
                            {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                
                            } else if
                                let imageUrl = editProfilePictureViewModel.loadInPageImage,
                                let url = URL(string: imageUrl)
                            {
                                AsyncImage(url: url){ image in
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                    
                                } placeholder: {
                                    SkeletonElement()
                                }
                                
                            } else {
                                Image("default-user-picture-placeholder")
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            }
                        }
                    })
                }
                .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                
                Section{
                    PhotosPicker(
                        selection: $editProfilePictureViewModel.pickedImage,
                        matching: .images
                    ) {
                        HStack{
                            if !editProfilePictureViewModel.isLoading{
                                Label("Upload picture", systemImage: "person.fill.viewfinder")
                            } else {
                                Spacer()
                                if editProfilePictureViewModel.isLoading{ ProgressView() }
                                Text("Upload picture")
                                Spacer()
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .onChange(of: editProfilePictureViewModel.pickedImage){
                        Task{ await editProfilePictureViewModel.uploadImage() }
                    }
                }
                .foregroundStyle(.white)
                .listRowBackground(Color.blue)
                
                Section{
                    Button{
                        Task{ await editProfilePictureViewModel.deleteImage() }
                    } label: {
                        HStack{
                            if !editProfilePictureViewModel.isDeleting{
                                Label("Delete", systemImage: "trash")
                            } else {
                                Spacer()
                                if editProfilePictureViewModel.isDeleting{ ProgressView() }
                                Text("Delete")
                                Spacer()
                            }

                        }
                        .foregroundStyle(Color.red)
                        .frame(maxWidth: .infinity)

                    }
                }
            }
            .navigationTitle("Profile picture")
            .navigationBarTitleDisplayMode(.inline)
            .listSectionSpacing(12)
            .listStyle(.insetGrouped)
            .contentMargins(.top, 12, for: .scrollContent)
            .alert("Error", isPresented: $editProfilePictureViewModel.showErrorBanner){
                Button("Ok") { editProfilePictureViewModel.hideError() }
            } message: {
                if let errorMessage = editProfilePictureViewModel.errorMessage{
                    Text(errorMessage)
                }
            }
        }
    }

}

#Preview {
    @Previewable @State var path = NavigationPath()
    AuthManager.setSessionId("f6dd6820-ca25-4192-a85b-ea08a8f121cb")
    
    return EditProfilePictureView(path: $path)
}
