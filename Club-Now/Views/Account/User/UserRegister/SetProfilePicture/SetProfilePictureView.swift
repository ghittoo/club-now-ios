//
//  SetProfilePictureView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/09/25.
//

import SwiftUI
import PhotosUI

struct SetProfilePictureView: View {
    @Binding var path: NavigationPath
    @State private var setProfilePictureViewModel = SetProfilePictureViewModel()
    
    var body: some View {
        List{
            Section{
                AccountImage(content: {
                    if !setProfilePictureViewModel.isLoading,
                        let image = setProfilePictureViewModel.image,
                        let shownImage = UIImage(data: image
                    ){
                        Image(uiImage: shownImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)

                    } else {
                        Image("registration-user-picture-placeholder")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    }
                })
            }
            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
            
            Section{
                PhotosPicker(
                    selection: $setProfilePictureViewModel.pickedImage,
                    matching: .images
                ) {
                    HStack{
                        if !setProfilePictureViewModel.isLoading{
                            Label("Upload picture", systemImage: "person.fill.viewfinder")
                        } else {
                            Spacer()
                            if setProfilePictureViewModel.isLoading{ ProgressView() }
                            Text("Upload picture")
                            Spacer()
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
                .onChange(of: setProfilePictureViewModel.pickedImage){
                    Task {
                        await setProfilePictureViewModel.uploadImage()
                        path = NavigationPath()
                    }
                }
            }
            .foregroundStyle(.white)
            .listRowBackground(Color.blue)
            
            Section{
                Button{
                    path = NavigationPath()
                } label: {
                    Text("Upload later")
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .navigationTitle("Profile picture")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .alert("Error", isPresented: $setProfilePictureViewModel.showErrorBanner){
            Button("Ok") { setProfilePictureViewModel.hideError() }
        } message: {
            if let errorMessage = setProfilePictureViewModel.errorMessage{
                Text(errorMessage)
            }
        }
    }
    
}

#Preview {
    @Previewable @State var path = NavigationPath()

    SetProfilePictureView(
        path: $path
    )
}
