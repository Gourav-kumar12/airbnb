//
//  ProfileView.swift
//  airbnb
//
//  Created by Gourav  on 12/09/25.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
            
        VStack(alignment: .leading){
            VStack(alignment: .leading, spacing: 8){
                Text("Profile")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding(.horizontal)
                
                Text("Log in to start planning your trip ")
                    .padding()
                
                //button
                Button{
                    
                }label: {
                    Text("Log in")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .frame(width: 360, height: 50)
                        .background(Color.pink)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    
                }
                .padding()
                
                HStack{
                    Text("Don't have an account?")
                    
                    Text("Sign up")
                        .fontWeight(.bold)
                        .underline()
                }
                .font(.caption)
                .padding(.horizontal)
                
                
            }
            
            //profile setting
            
            
            VStack(spacing: 25){
                ProfileSetting(imageName: "gear", title: "Setting")
                ProfileSetting(imageName: "gear", title: "Accessibility")
                ProfileSetting(imageName: "questionmark.circle", title: "Visit the help center")

            }
            .padding()
            
        }
    }
}

#Preview {
    ProfileView()
}
