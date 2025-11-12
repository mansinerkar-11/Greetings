//
//  RotatableCircleView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 07/11/25.
//

import SwiftUI

struct RotatableCircleView: View {
    let linewidth = 15.0
    let diameter = 70.0
    
    @State private var isrotating: Bool = false
    
    var angle: Angle{
        isrotating ? .zero : Angle(degrees: 360)
    }
    
    var anglulerGradient : AngularGradient{
        AngularGradient.init(gradient: Gradient(colors: [.pink, .purple,.blue, .orange,.yellow]), center: .center, angle: .zero)
    }
    var body: some View {
        
        Circle()
            .strokeBorder(anglulerGradient, lineWidth: linewidth)
            .rotationEffect(angle)
            .frame(width: diameter, height: diameter)
            .onTapGesture {
                withAnimation {
                    isrotating.toggle()
                }
            }
    }
}

#Preview {
    RotatableCircleView()
}
