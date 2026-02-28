//
//  ClubPage.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

import SwiftUI

struct ClubPage: View{
    @Binding private var path: NavigationPath
    @State private var clubPageViewModel: ClubPageViewModel
    @State private var listHeight: CGFloat = 5000 //usato insieme all'onScrollGeometryChange perchè altrimenti List dentro all'elemento Scroll view collassa e ha altezza 0
        
    init(path: Binding<NavigationPath>, clubId: String){
        clubPageViewModel = ClubPageViewModel(clubId: clubId)
        self._path = path
    }
    
    var body: some View{
        ZStack{
            if clubPageViewModel.isLoading == true {
                SkeletonClubPage()
                
            } else if let club = clubPageViewModel.club {
                ScrollView{
                    VStack(spacing: 0){
                        ImageCarouselView(club.images)
                        
                        List {
                            Section{
                                ClubHeadingView(
                                    name: club.name,
                                    averageRating: club.ratings.averageRating
                                )
                                .listRowBackground(Color.clear)
                                .listRowInsets(EdgeInsets(top: 0, leading: 12, bottom: 0, trailing: 12))
                            }
                            
                            Section{
                                AddressView(
                                    country: club.address.country,
                                    city: club.address.city,
                                    street: club.address.street,
                                    streetNumber: club.address.streetNumber,
                                    area: club.address.area
                                )
                                
                                QuickActionsView(
                                    clubId: club.clubId,
                                    maps: club.maps,
                                    isFavorite: club.isFavorite,
                                )
                         
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            if club.openings.season.seasonId != 2 {
                                Section{
                                    SeasonalClosureView(
                                        season: club.openings.season,
                                        serverDate: club.openings.serverDate
                                    )
                                }
                                .listRowBackground(Color.orange)
                            }
                            
                            if let temporaryClosure = club.openings.temporaryClosure {
                                Section{
                                    TemporaryClosureView(
                                        temporaryClosure: temporaryClosure,
                                        serverDate: club.openings.serverDate
                                    )
                                }
                                .listRowBackground(Color.orange)
                                .listRowSeparatorTint(.primary)
                            }

                            
                            Section(header: Text("Events")){
                                FeaturedEventView(
                                    path: $path,
                                    featuredEvent: club.featuredEvent,
                                )
                                .listRowInsets(EdgeInsets())
                            }
                            if club.featuredEvent != nil {
                                Section{
                                    NavigationLink(value: NavDestinations.EventsPage(clubId: club.clubId)){
                                        Label("View all upcoming events", systemImage: "calendar")
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                            
                            Section(header: Text("Opening")){
                                OpeningSeasonView(
                                    season: club.openings.season
                                )
                            }
                            
                            Section{
                                OpeningHoursView(
                                    hours: club.openings.hours
                                )
                            }
                            
                            Section(header: Text("Services")){
                                ServicesView(
                                    services: club.services
                                )
                            }
                            
                            Section(header: Text("Music genres")){
                                MusicGenresView(
                                    musicGenres: club.musicGenres
                                )
                            }
                            
                            Section(header: Text("Dress code")){
                                DressCodeView(
                                    dressCode: club.dressCode
                                )
                            }
                            
                            Section(header: Text("Description")){
                                DescriptionView(
                                    description: club.description
                                )
                            }
                            
                            Section(header: Text("Ratings")){
                                RatingsInfoView(
                                    ratings: club.ratings
                                )
                                RatingsStatsView(
                                    ratings: club.ratings
                                )
                            }
                            
                            ReviewsView(
                                clubId: club.clubId,
                                reviews: club.reviews,
                                hasMoreReviews: club.hasMoreReviewsToLoad,
                                userReview: club.userReview,
                            )
                            
                        }
                        .listSectionSpacing(12)
                        .listStyle(.insetGrouped)
                        .contentMargins(.top, 12, for: .scrollContent)
                        .scrollDisabled(true)
                        .frame(height: listHeight)
                        .onScrollGeometryChange(for: CGFloat.self, of: \.contentSize.height) { _, newValue in
                            if newValue > 0 {
                                listHeight = newValue
                            }
                        }
                    }
                }
                .navigationTitle(club.name)
                .navigationBarTitleDisplayMode(.inline)
                
                PricesBarView(
                    path: $path,
                    clubId: club.clubId,
                    prices: club.prices,
                )

            }
        }
        .task{
            do{
                try await clubPageViewModel.loadClub()
                
            } catch {
                print("Error fetching or decoding club data: \(error)")
            }
        }
        .toolbarVisibility(.hidden, for: .tabBar)
    }
    
}

#Preview {
    @Previewable @State var path = NavigationPath()
    let clubId = "4bf2BgdZmZ3GoOHgFWiy"
    
    ClubPage(
        path: $path,
        clubId: clubId
    )
    .environment(AuthManager())
}
