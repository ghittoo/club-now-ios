//
//  SearchPageViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/08/25.
//

import Foundation

extension SearchPage{

    @Observable
    class SearchPageViewModel{
        var searchQuery = SearchQuery.createEmpty()
        var showAdvancedFilters: Bool = false
                
        func getSearchQuery() -> SearchQuery{
            return SearchQuery(
                city: self.searchQuery.city,
                country: (self.showAdvancedFilters == true && self.searchQuery.country != "") ? self.searchQuery.country : nil,
                name: (self.showAdvancedFilters == true && self.searchQuery.country != "") ? self.searchQuery.name : nil,
                date: (self.showAdvancedFilters == true) ? self.searchQuery.date : nil
            );
        }
    }
}
