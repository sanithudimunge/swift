//
//  ContentsPage.swift
//  BookApp
//
//  Created by Sanithu on 2026-06-09.
//

import SwiftUI

struct ContentsPage: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 32)
                .padding(.vertical, 40)
                .foregroundStyle(.blue)
                .padding()
                .shadow(radius: 20)
            VStack {
                Spacer()
                Text("Table of Contents")
                    .underline()
                    .font(.title)
                    .foregroundStyle(.orange)
                    .fontWeight(.bold)
                    .padding(.bottom)
                Text("1. Myself")
                Text("2. My Projects")
                Text("3. My Dreams")
                Spacer()
            }
        }
    }
}

#Preview {
    ContentsPage()
}
