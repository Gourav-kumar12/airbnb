//
//  ExploreView.swift
//  airbnb
//
//  Created by Gourav on 08/09/25.
//

import SwiftUI

struct ExploreView: View {
    
    //state searchBar
    //pass the data Explore service and ExploreViewModel data
    @State private var DestinationSearchView = false
    @StateObject var viewModel = ExploreViewModel(service:ExploreServices())
    
    
    var body: some View {
        NavigationStack {
            
            if DestinationSearchView {
                //file bind  to @state variable
                showDestinationSearchView(show: $DestinationSearchView)
            }
            else{
                searchAndFilterBar()
                    .onTapGesture {
                        withAnimation(.snappy){
                            DestinationSearchView.toggle()
                        }
                            
                    }
                
                ScrollView {
                    // searchBar
                    
                    LazyVStack(spacing: 32) {
                        ForEach(viewModel.listings) { listing in
                            
                            NavigationLink {
                                ListingDetailView(listing: listing)  //  Destination page
                                    .navigationBarBackButtonHidden()
                            } label: {
                                ListingItemView(listing: listing)
                                //  Clickable item
                                    .frame(height: 400)
                                
                            }
                        }
                    }
                    .padding(.vertical)
                }
            }
            
        }
    }
}

#Preview {
    ExploreView()
}
