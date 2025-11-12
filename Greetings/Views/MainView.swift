//
//  MainView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 08/11/25.
//

import SwiftUI

struct MainView: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    var isPortait : Bool{
        horizontalSizeClass == .compact && verticalSizeClass == .regular
    }
    
    var isiPad : Bool{
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
    
    var body: some View {
        if isPortait || isiPad {
            GreetingsView()
        }else{
            LandscapeGreetingsView()
        }
    }
}

#Preview {
    MainView()
}
