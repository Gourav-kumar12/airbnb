//
//  wishlist.swift
//  airbnb
//
//  Created by Gourav  on 12/09/25.
//

import SwiftUI

struct wishlist: View {
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading, spacing: 20){
                
                VStack(alignment: .leading){
                    Text("Logi to views your wishlist")
                        .font(.headline)
                        .fontWeight(.semibold)
                    Text("you can create a wishlist by clicking on the heart icon")
                        .font(.footnote)
                }
                
                
                //button
                Button{
                    
                }label: {
                    Text("Wishlist")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .frame(width: 360, height: 50)
                        .background(Color.pink)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    
                }
                Spacer()
            }
            .padding()
            .navigationTitle("Wishlist")
        }
    }
}

#Preview {
    wishlist()
}
