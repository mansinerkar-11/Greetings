//
//  GreetingsTextView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 07/11/25.
//

import SwiftUI

struct GreetingsTextView: View {
    @Binding var subtitle: String
    var subtitles:[String] = [
        "Exploring iOS Programming",
        "Exploring swift",
        "Learning swift",
        "Learning swfitUI",
        "I love programming",
    
    ]
    var body: some View {
        
        VStack(alignment: .leading, spacing: 0){
            Text("Greetings")
                .font(.largeTitle)
                .fontWeight(.semibold)
            Text(subtitle)
                .font(.headline)
                .fontWeight(.thin)
            
            
        }
        .onTapGesture {
            subtitle = subtitles.randomElement() ?? "New Programming"
        }
        
    }
}

#Preview {
    GreetingsTextView(subtitle: .constant("Exploring ios Programming"))
}
