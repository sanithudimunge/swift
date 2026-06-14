//
//  ContentView.swift
//  BookApp
//
//  Created by Sanithu on 2026-06-09.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            CoverPage()
            ContentsPage()
        }
        .tabViewStyle(.page)
        .background(.orange)
    }
}

#Preview {
    ContentView()
}
