//
//  ExploreServices.swift
//  airbnb
//
//  Created by Gourav  on 15/09/25.
//

import Foundation

class ExploreServices{
    
    func fetchListing() async throws -> [Listing]{
        return DeveloperPreview.shared.listings
    } 
}
