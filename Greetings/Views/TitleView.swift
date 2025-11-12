//
//  TitleView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 03/11/25.
//

import SwiftUI

struct TitleView: View {

    
    @State private var subtitle = "Exploring swift"
    
  
    var body: some View {
        HStack {
            
            GreetingsTextView(subtitle: $subtitle)
        
            Spacer()
            
            RotatableCircleView()
            
        }
        
    }
}

#Preview {
    VStack {
        TitleView()
        Spacer()
    }
    .padding()
}
