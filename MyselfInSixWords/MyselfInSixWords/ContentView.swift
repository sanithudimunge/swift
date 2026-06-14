//
//  ContentView.swift
//  MyselfInSixWords
//
//  Created by Sanithu on 2026-06-09.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack(spacing: 20) {
            VStack(spacing: 20) {
                Text("Creative")
                    .padding()
                    .background(Color.orange, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(radius: 8)
                Text("Dedicated")
                    .padding()
                    .background(Color.cyan, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(radius: 8)
                Text("Friendly")
                    .padding()
                    .background(Color.mint, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(radius: 8)

                
            }
            VStack(spacing: 20) {
                Text("Punctual")
                    .padding()
                    .background(Color.green, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(radius: 8)
                Text("Volunteering")
                    .padding()
                    .background(Color.blue, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(radius: 8)
                Text("Patient")
                    .padding()
                    .background(Color.yellow, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(radius: 8)
                
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
