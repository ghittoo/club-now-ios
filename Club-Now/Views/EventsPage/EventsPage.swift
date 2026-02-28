//
//  EventPageView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 04/09/25.
//

import SwiftUI

struct EventsPage: View {
    @Binding private var path: NavigationPath
    @State private var eventPageViewModel: EventsPageViewModel
        
    init(path: Binding<NavigationPath>, clubId: String){
        self._path = path
        eventPageViewModel = EventsPageViewModel(clubId: clubId)
    }
    
    var body: some View {
        List {
            if eventPageViewModel.events.count == 0 {
                SkeletonGroupEventCardView()
                
            } else {
                ForEach(eventPageViewModel.events, id: \.id){ event in
                    Section{
                        EventCardView(
                            data: event
                        )
                        .listRowInsets(EdgeInsets(.zero))
                        .task{
                            //Infinite scroll
                            guard
                                event == eventPageViewModel.events.last &&
                                !eventPageViewModel.isLoading &&
                                !eventPageViewModel.noMoreEventsToLoad
                            else { return }
                            
                            do {
                                try await eventPageViewModel.loadMoreEvents()
                                
                            } catch {
                                print("Error fetching or decoding clubs: \(error)")
                            }
                        }
                        
                    }
                }
                
                if eventPageViewModel.isLoading{
                    SkeletonGroupEventCardView()
                }
            }
        }
        .navigationTitle("Events")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(20)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .scrollIndicators(.hidden)
        .task{
            do {
                try await eventPageViewModel.loadMoreEvents()
                
            } catch {
                print("Error fetching or decoding events: \(error)")
            }
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    let clubId = "4bf2BgdZmZ3GoOHgFWiy"

    EventsPage(
        path: $path,
        clubId: clubId
    )
}
