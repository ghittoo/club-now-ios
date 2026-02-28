//
//  HomePage.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 07/08/25.
//

import SwiftUI

struct SearchResults: View {
    @State private var searchResultsViewModel: SearchResultsViewModel
    @Binding private var path: NavigationPath
    
    init(path: Binding<NavigationPath>, searchQuery: SearchQuery) {
        self.searchResultsViewModel = SearchResultsViewModel(searchQuery: searchQuery)
        self._path = path
    }
    
    var body: some View {
        VStack{
            if searchResultsViewModel.isLoading == false && searchResultsViewModel.clubs.isEmpty {
                List{
                    VStack(alignment: .leading){
                        Text("No results").fontWeight(.bold)
                        Text("Your search did not produce any results").foregroundStyle(.secondary)
                    }
                    
                    Button{
                        path.removeLast()
                        path.removeLast()
                        path.append(NavDestinations.searchPage)
                        
                    } label: {
                        Label("Run a new search", systemImage: "magnifyingglass")
                    }
                }
                .listSectionSpacing(12)
                .listStyle(.insetGrouped)
                .contentMargins(.top, 12, for: .scrollContent)
                
            } else {
                ScrollView{
                    LazyVStack(spacing: cardSpacing){
                        ForEach(searchResultsViewModel.clubs) { club in
                            NavigationLink(value: NavDestinations.clubPage(clubId: club.clubId)){
                                ClubCardView(
                                    data: club
                                )
                            }
                            .foregroundStyle(.primary)
                        }
                        
                        if(searchResultsViewModel.isLoading){
                            SkeletonGroupClubCardView()
                        }
                        
                    }
                    .padding(12)
                    .scrollTargetLayout()
                }
                .scrollIndicators(.hidden)
            }
        }
        .navigationTitle(searchResultsViewModel.searchQueryToString())
        .navigationBarTitleDisplayMode(.inline)
        .task{
            do {
                try await searchResultsViewModel.loadMoreClubs()
            } catch {
                print("Error fetching or decoding clubs: \(error)")
            }
        }
        .onScrollTargetVisibilityChange(idType: ClubCard.ID.self, threshold: 0.3) { clubId in
            if let lastClub = searchResultsViewModel.clubs.last, clubId.contains(where: { $0 == lastClub.id}) {
                guard !searchResultsViewModel.isLoading else { return }
                
                Task{
                    do {
                        try await searchResultsViewModel.loadMoreClubs()
                    } catch {
                        print("Error fetching or decoding clubs: \(error)")
                    }
                }
            }
        }
        
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    let searchQuery = SearchQuery(
        city: "M"
    )
    
    SearchResults(
        path: $path,
        searchQuery: searchQuery
    )
}
