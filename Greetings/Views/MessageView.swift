//
//  MessageView.swift
//  Greetings
//
//  Created by Mansi Nerkar on 03/11/25.
//

import SwiftUI

struct MessageView: View {
    let messages: [DataItemModel] = [
        .init(
            text: "Hello there!",
            color: .green
        ),
        .init(
            text: "Welcome to Swift",
            color: .gray
        ),
        .init(
            text: "Are you ready to, ",
            color: .yellow
        ),
        .init(
            text: "Strart Exploring? ",
            color: .red
        ),
        .init(
            text: "Boom",
            color: .purple
        ),
        .init(
            text: "I Love",
            color: .cyan
        ),
        .init(
            text: "Swift Programming",
            color: .indigo
        )
        ]

    var body: some View {
        VStack(alignment: .leading) {
            ForEach(messages){ dataItem in
                TextView( text: dataItem.text,color: dataItem.color)
            }
        }
    }
}

#Preview {
    MessageView()
}
