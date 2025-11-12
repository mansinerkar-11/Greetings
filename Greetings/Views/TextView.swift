//
//  TextView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 03/11/25.
//

import SwiftUI

struct TextView: View {
    var text: String
    @State var color: Color
    
    let colors : [Color] = [
        .red,
        .blue,
        .yellow,
        .purple,
        .green,
        .black,
        .orange,
        .pink,
        .gray,
        .brown,
        .cyan,
        .teal,
        .indigo,
        .mint,
    ]
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    var isPortait : Bool{
        horizontalSizeClass == .compact && verticalSizeClass == .regular
    }
    
    var isiPad : Bool{
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
    
    var font: Font {
        isiPad ? .largeTitle : .body
        
    }
    
    var body: some View {
        Text(text)
            .font(font)
            .fontWeight(.semibold)
            .foregroundStyle(.white)
            .padding()
            .background(color.opacity(0.4))
            
            .border(color)
            .opacity(1)
            .cornerRadius(20.0)
            .shadow(
                color: color,
                radius: 5,
                x: 10,
                y: 10
            )
            
            .onTapGesture {
                //                Randomly change the colour
                
               
                    color = colors.randomElement() ?? .red
                
                }
    }
}

#Preview {
    VStack {
        TextView(text: "Hello there!", color: .green)
        TextView(text: "Hummus", color: .blue)
        TextView(text: "Pease", color: .purple)
        TextView(text: "maker", color: .gray)
    }
}
