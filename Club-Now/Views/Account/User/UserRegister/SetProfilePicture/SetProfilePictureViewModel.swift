//
//  SetProfilePictureViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/09/25.
//

import Foundation
import _PhotosUI_SwiftUI
import SwiftUI

extension SetProfilePictureView{
    
    @Observable
    class SetProfilePictureViewModel{
        private let api_getPresignedUrl = URL(string: "\(URLs.backend)/api/Image/GetUserPresignedUploadUrl")!
        private let api_postNotifyUpload = URL(string: "\(URLs.backend)/api/Image/ConfirmUserImageUpload")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        
        var pickedImage: PhotosPickerItem?
        var image: Data?
        
        func uploadImage() async -> Void {
            guard !isLoading else { return }
            
            isLoading = true

            do {
                if let pickedImage = try await pickedImage?.loadTransferable(type: Data.self){
                    try await ImageUploader().upload(
                        image: pickedImage,
                        api_getPresignedUrl: api_getPresignedUrl,
                        api_postNotifyUpload: api_postNotifyUpload,
                    )
                    
                    image = pickedImage
                }
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        func showError(_ message: String) -> Void {
            self.errorMessage = message
            self.showErrorBanner = true
        }

        func hideError() -> Void {
            self.errorMessage = nil
            self.showErrorBanner = false
        }
    }
}
