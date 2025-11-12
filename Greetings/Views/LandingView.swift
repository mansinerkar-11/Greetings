//
//  SwiftUIView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 07/11/25.
//

import SwiftUI

struct LandingView: View {
    var body: some View {
    
        ZStack {
            BackgroundView()
                .ignoresSafeArea()
            
            withAnimation(.spring) {
                VStack(alignment: .center){
                    Text("Greetings")
                        .font(.largeTitle)
                        .bold()
                        .padding(10)
                    Image("Android Compact - 1-3")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 620, height: 120)
                    
                    Text("Made by Mansi Nerkar")
                        .font(.caption)
                    
                }
            }
        }
        
        
    }
    
}

#Preview {
    LandingView()
}
