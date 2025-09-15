//
//  ListingItemView.swift
//  airbnb
//
//  Created by Gourav  on 08/09/25.
//

import SwiftUI

struct ListingItemView: View {
    //
    let listing: Listing

    var body: some View {
                
        VStack(spacing : 8){
            //TabView use image ko scrolable bnne ke liye
            ListingResourseView(listing: listing)
            .frame(height: 300)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        
            HStack(alignment: .top){
                
                VStack(alignment:.leading){
                    Text("\(listing.city), \(listing.state)")
                        .fontWeight(.semibold)
                        .foregroundStyle(.black)
                    Text("12 min away")
                        .foregroundStyle(.gray)
                    Text("Nov 1 - 5")
                        .foregroundStyle(.gray)

                    Text(" $\(listing.pricePerNights)")
                        .fontWeight(.semibold)
                        .foregroundStyle(.black)
                }
                
                Spacer()
                
                HStack{
                    Image(systemName:"star.fill")
                    Text("\(listing.rating)")
                    
                }
                .foregroundStyle(.black)
            }
            .font(.footnote)
        }
        .padding()
    }
}

#Preview {
    ListingItemView(listing: DeveloperPreview.shared.listings[0])
}
