//
//  BackgroundView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 03/11/25.
//

import SwiftUI

struct BackgroundView: View {
    var body: some View {
        LinearGradient(colors: [.myblue1 , .myblue2], startPoint: .topLeading, endPoint: .bottomTrailing)
            .opacity(1)
            .ignoresSafeArea()
    }
}  

#Preview {
    BackgroundView()
}
