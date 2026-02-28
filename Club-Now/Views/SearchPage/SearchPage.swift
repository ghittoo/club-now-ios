//
//  SearchPage.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 12/08/25.
//

import SwiftUI

struct SearchPage: View {
    @State private var searchPageViewModel = SearchPageViewModel()
    @Binding var path: NavigationPath
    
    var body: some View {
        List{
            HStack{
                TextField("Enter a city", text: $searchPageViewModel.searchQuery.city)
            }
            
            Section("Advanced filters"){
                Toggle(isOn: $searchPageViewModel.showAdvancedFilters) {
                    Text("Show advanced filters")
                }
                
                if searchPageViewModel.showAdvancedFilters == true {
                    HStack{
                        TextField("Enter a country", text: Binding(
                            get: { searchPageViewModel.searchQuery.country ?? "" },
                            set: { searchPageViewModel.searchQuery.country = $0 }
                        ))
                    }
                    
                    HStack{
                        TextField("Enter a club name", text: Binding(
                            get: { searchPageViewModel.searchQuery.name ?? "" },
                            set: { searchPageViewModel.searchQuery.name = $0 }
                        ))
                    }
                    
                    DatePicker(selection: Binding(
                            get: { searchPageViewModel.searchQuery.date ?? Date() },
                            set: { searchPageViewModel.searchQuery.date = $0 }
                        ),
                       displayedComponents: .date
                    ) {
                        Text("Enter a date")
                    }
                    
                }
            }
            
            Button{
                path.append(NavDestinations.searchResults(searchQuery: searchPageViewModel.getSearchQuery()))
                
            } label: {
                Label("Search", systemImage: "magnifyingglass")
            }

        }
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
        .textInputAutocapitalization(.never)
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    
    SearchPage(
        path: $path
    )
}
