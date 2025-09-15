//
//  TabView.swift
//  airbnb
//
//  Created by Gourav  on 12/09/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        
        TabView {
            ExploreView()
                .tabItem { Label("Explore", systemImage: "magnifyingglass")
                }
           
            wishlist()
                .tabItem{
                    Label("Wishlist", systemImage: "heart")
                }
            
            ProfileView()
                .tabItem{
                    Label("Profile", systemImage: "person.circle")
                }
            
        }
    }
}

#Preview {
    MainTabView()
}
