//
//  ContentView.swift
//  ChatPrototype
//
//  Created by Sanithu on 2026-06-08.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 25) {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
            HStack {
                ChatBubble(message: "hello", isOrange: true)
                Spacer()
            }
            HStack {
                Spacer()
                ChatBubble(message: "i'm heree", isOrange: false)
            }
            HStack {
                ChatBubble(message: "yooo whasup", isOrange: true)
                Spacer()
            }
            HStack {
                Spacer()
                ChatBubble(message: "i'm gooooood", isOrange: false)
            }

//            Text("Knock, knock!")
//                .padding()
//                .background(Color.red, in: RoundedRectangle(cornerRadius: 8))
//                .shadow(radius: 4)
//            Text("Who's there?")
//                .padding()
//                .background(Color.blue, in: RoundedRectangle(cornerRadius: 8))
//                .shadow(radius: 4)
//            Text("Ur so COOL!")
//                .padding()
//                .background(Color.green, in: RoundedRectangle(cornerRadius: 8))
//                .shadow(radius: 4)
//            Text("THANK YOU! YOU TOO!")
//                .padding()
//                .background(Color.brown, in: RoundedRectangle(cornerRadius: 8))
//                .shadow(radius: 4)



        }
        .padding()
    }
}

struct ChatBubble: View {
    let message: String
    let isOrange: Bool
    
    var bubbleColor: Color {
        if isOrange {
            return Color.orange
        } else {
            return Color.teal
        }
    }
    
    var body: some View {
        Text(message)
            .padding()
            .background(bubbleColor, in: RoundedRectangle(cornerRadius: 8))
            .shadow(radius: 4)
    }
}

#Preview {
    ContentView()
}
