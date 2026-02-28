//
//  FavoritesView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import SwiftUI

struct FavoritesView: View {
    @State private var favoritesViewModel = FavoritesViewModel()
    
    var body: some View {
        List{
            if favoritesViewModel.favorites.isEmpty && favoritesViewModel.isLoading == false {
                VStack(alignment: .leading, spacing: 12) {
                    Text("No clubs added to favorites")
                        .fontWeight(.semibold)
                    Text("To add a club to favorites, tap the heart button when viewing the club page.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
                
            } else {
                ForEach(favoritesViewModel.favorites, id: \.clubId) { favorite in
                    Section{
                        FavoriteCardView(
                            data: favorite,
                            deleteAction: { () async -> Void in
                                await favoritesViewModel.deleteFavorite(clubId: favorite.clubId)
                            }
                        )
                        .listRowInsets(EdgeInsets(.zero))
                        .task{
                            //Infinite scroll
                            guard
                                favorite == favoritesViewModel.favorites.last &&
                                favoritesViewModel.isLoading == false &&
                                favoritesViewModel.hasMoreFavoritesToLoad == true
                            else { return }
                            
                            await favoritesViewModel.loadFavorites()
                        }
                    }
                }
                
                if favoritesViewModel.isLoading{
                    SkeletonGroupFavoriteCardView()
                }

            }
        }
        .navigationTitle("Favorites")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .task { await favoritesViewModel.loadFavorites() }
        .alert("Error", isPresented: $favoritesViewModel.showErrorBanner){
            Button("Ok") { favoritesViewModel.hideError() }
            
        } message: {
            if let errorMessage = favoritesViewModel.errorMessage{
                Text(errorMessage)
            }
        }
    }
}

#Preview {
    FavoritesView()
}
