//
//  LandscapeGreetingsView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 07/11/25.
//

import SwiftUI

struct LandscapeGreetingsView: View {
    var body: some View {
        ZStack {
            
            BackgroundView()
            
            HStack{
                
                VerticalTitleView()
                
                Spacer()
                
                ScrollView {
                    MessageView()
                }
                
                
            }
            .padding()
        }
    }
}

#Preview {
    LandscapeGreetingsView()
}
