//
//  EditProfilePictureViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/09/25.
//

import Foundation
import _PhotosUI_SwiftUI

extension EditProfilePictureView{
    
    @Observable
    class EditProfilePictureViewModel{
        private let api_getPicture = URL(string: "\(URLs.backend)/api/Image/GetUserImage")!
        private let api_getPresignedUrl = URL(string: "\(URLs.backend)/api/Image/GetUserPresignedUploadUrl")!
        private let api_postNotifyUpload = URL(string: "\(URLs.backend)/api/Image/ConfirmUserImageUpload")!
        private let api_deletePicture = URL(string: "\(URLs.backend)/api/Image/DeleteUserImage")!

        var isLoadingInPage = true
        var isLoading = false
        var isDeleting = false
        var showErrorBanner = false
        var errorMessage: String?
        
        var pickedImage: PhotosPickerItem?
        var image: Data?
        var loadInPageImage: String?
        
        private func fetchLoadInPage() async throws -> String? {
            var req = URLRequest(url: api_getPicture)
            req.httpMethod = "GET"
            req.setValue("application/json", forHTTPHeaderField: "Accept")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(String.self, from: data)

            } else if httpResponse?.statusCode == 204 {
                return nil
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        private func fetchDeleteImage() async throws -> Void {
            var req = URLRequest(url: api_deletePicture)
            req.httpMethod = "DELETE"
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            
            let (_, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadInPage() async -> Void {
            guard !isLoading else { return }
            
            isLoading = true

            do {
                loadInPageImage = try await fetchLoadInPage()
                isLoadingInPage = false
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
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
                    loadInPageImage = nil
                }

            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        func deleteImage() async -> Void {
            guard !isDeleting else { return }
            
            isDeleting = true

            do {
                try await fetchDeleteImage()
                image = nil
                pickedImage = nil
                loadInPageImage = nil

            } catch {
                showError(error.localizedDescription)
            }
            
            isDeleting = false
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
