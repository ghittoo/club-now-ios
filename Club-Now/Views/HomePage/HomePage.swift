//
//  HomePage.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 07/08/25.
//

import SwiftUI

enum NavDestinations: Hashable {
    case searchPage
    case searchResults(searchQuery: SearchQuery)
    case clubPage(clubId: String)
    case EventsPage(clubId: String)
    case EventPrices(eventId: String)
    case ClubPrices(clubId: String)
}

struct HomePage: View {
    @State private var homePageViewModel = HomePageViewModel()
    @State private var openSearchPage = false
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path){
            HStack{
                NavigationLink(value: NavDestinations.searchPage){
                    Label("Search", systemImage: "magnifyingglass")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .padding(.vertical, 5)
                .padding(.horizontal, 12)
                
            }
            
            ScrollView{
                LazyVStack(spacing: cardSpacing) {
                    ForEach(homePageViewModel.clubs) { club in
                        NavigationLink(value: NavDestinations.clubPage(clubId: club.clubId)){
                            ClubCardView(
                                data: club
                            )
                            .task{
                                //Infinite scroll
                                guard
                                    club == homePageViewModel.clubs.last &&
                                    homePageViewModel.isLoading == false &&
                                    homePageViewModel.noMoreClubsToLoad == false
                                else { return }
                                
                                do {
                                    try await homePageViewModel.loadMoreClubs()
                                    
                                } catch {
                                    print("Error fetching or decoding clubs: \(error)")
                                }
                            }
                        }
                        .foregroundStyle(.primary)
                    }
                    
                    if(homePageViewModel.isLoading) {
                        SkeletonGroupClubCardView()
                    }
                }
                .padding(12)
                .scrollTargetLayout()
                
            }
            .scrollIndicators(.hidden)
            .task{
                do {
                    try await homePageViewModel.loadMoreClubs()
                    
                } catch {
                    print("Error fetching or decoding clubs: \(error)")
                }
            }
            .navigationTitle("Explore")
            .navigationBarHidden(true)
            .navigationDestination(for: NavDestinations.self) { value in
                switch value {
                    case .searchPage:
                        SearchPage(
                            path: $path
                        )
                    
                    case .searchResults(let searchQuery):
                        SearchResults(
                            path: $path,
                            searchQuery: searchQuery,
                        )
                    
                    case .clubPage(let clubId):
                        ClubPage(
                            path: $path,
                            clubId: clubId,
                        )
                    
                    case .EventsPage(let clubId):
                        EventsPage(
                            path: $path,
                            clubId: clubId,
                        )
                    
                    case .EventPrices(let eventId):
                        EventPricesView(
                            eventId: eventId
                        )
                    
                    case .ClubPrices(let clubId):
                        ClubPricesView(
                            clubId: clubId
                        )
                }
            }
            .alert("Error", isPresented: $homePageViewModel.showErrorBanner){
                Button("Ok") { homePageViewModel.hideError() }
                
            } message: {
                if let errorMessage = homePageViewModel.errorMessage{
                    Text(errorMessage)
                }
            }
            
        }
    }
}

#Preview {
    HomePage()
}
