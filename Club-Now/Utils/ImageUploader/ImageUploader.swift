//
//  ImageUploader.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/09/25.
//

import Foundation
import Photos
import UIKit

struct ImageUploader{
    func upload(image: Data, api_getPresignedUrl: URL, api_postNotifyUpload: URL) async throws -> Void{
        let response = try await generatePresignedUrl(api_getPresignedUrl)
        let presignedUrl = URL(string: response.signedUrl)!
        let imageId = response.imageId

        let jpegImage = try convertToJpeg(image: image)
        try await uploadToPresignedUrl(presignedUrl, image: jpegImage)
        
        Task { try await notifyUpload(api_postNotifyUpload, imageId: imageId) }
    }
    
    private func convertToJpeg(image: Data) throws -> Data{
        guard let uiImage = UIImage(data: image) else {
            throw NetworkError.custom("An error occurred during the processing of the image")
         }
        
        guard let resizedImage = resizeImage(image: uiImage) else {
            throw NetworkError.custom("An error occurred during the processing of the image")
        }
        
        guard let jpegData = resizedImage.jpegData(compressionQuality: 0.8) else {
            throw NetworkError.custom("An error occurred during the processing of the image")
        }
        
        return jpegData
    }
    
    /**
     Scales the image proportionally and sets the longest side to 1920 if it is greater
     */
    private func resizeImage(image: UIImage, maxWidthOrHeight: CGFloat = 1920) -> UIImage? {
        let width = image.size.width
        let height = image.size.height
        
        // Calcola il rapporto di ridimensionamento per mantenere le proporzioni
        let scaleFactor = min(maxWidthOrHeight / width, maxWidthOrHeight / height)
        
        // Se l'immagine è già più piccola di maxWidthOrHeight, restituisci l'originale
        if scaleFactor >= 1.0 {
            return image
        }
        
        let newWidth = width * scaleFactor
        let newHeight = height * scaleFactor
        let newSize = CGSize(width: newWidth, height: newHeight)
        
        // Disegna l'immagine ridimensionata
        UIGraphicsBeginImageContextWithOptions(newSize, false, image.scale)
        image.draw(in: CGRect(origin: .zero, size: newSize))
        let resizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return resizedImage
    }

    /**
     Request to generate a presigned url
     */
    private func generatePresignedUrl(_ api_getPresignedUrl: URL) async throws -> ImagePresignedUrl {
        var req = URLRequest(url: api_getPresignedUrl)
        req.httpMethod = "GET"
        req.setValue("application/json", forHTTPHeaderField: "Accept")
        req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
        
        let (data, response) = try await URLSession.shared.data(for: req)
        let httpResponse = response as? HTTPURLResponse
        
        if httpResponse?.statusCode == 200 {
            print("link generato")
            return try JSONDecoder().decode(ImagePresignedUrl.self, from: data)
            
        } else {
            throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
        }
    }
    
    /**
     Upload of the image to the presigned url
     */
    private func uploadToPresignedUrl(_ presignedUrl: URL, image: Data) async throws -> Void {
        var req = URLRequest(url: presignedUrl)
        req.httpMethod = "PUT"
        req.httpBody = image
        
        let (_, response) = try await URLSession.shared.data(for: req)
        let httpResponse = response as? HTTPURLResponse
        
        if httpResponse?.statusCode == 200 {
            return
            
        } else {
            throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
        }
    }
    
    /**
     Notifies the backend that the upload of the image is complete. There is no need to wait the competion of this request
     */
    private func notifyUpload(_ api_postNotifyUpload: URL, imageId: String) async throws -> Void{
        var req = URLRequest(url: api_postNotifyUpload)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
        req.httpBody = convertToJson(imageId)

        let (_, response) = try await URLSession.shared.data(for: req)
        let httpResponse = response as? HTTPURLResponse
        
        if httpResponse?.statusCode == 200 {
            return
            
        } else {
            throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
        }

    }
}
