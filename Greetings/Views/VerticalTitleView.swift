//
//  VerticalTitleView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 07/11/25.
//

import SwiftUI

struct VerticalTitleView: View {
    
    
    @State private var subtitle = "Exploring swift"
    
  
    var body: some View {
        VStack(alignment: .leading) {
            
            GreetingsTextView(subtitle: $subtitle)
        
            
            RotatableCircleView()
           
            
        }
        
    }
}


#Preview {
    VerticalTitleView()
}
