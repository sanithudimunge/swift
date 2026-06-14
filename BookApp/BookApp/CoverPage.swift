//
//  CoverPage.swift
//  BookApp
//
//  Created by Sanithu on 2026-06-09.
//

import SwiftUI

struct CoverPage: View {
    var body: some View {
        VStack{
            ZStack {
                RoundedRectangle(cornerRadius: 30)
                    .frame(width: 150, height: 150)
                    .foregroundStyle(.blue)
                    .shadow(radius: 12)
                Image(systemName: "book.pages.fill")
                    .font(.system(size: 70))
                    .foregroundStyle(.orange)
                    .shadow(radius: 8)
            }
            Text("This is my Book App!")
                .font(.title)
                .fontWeight(.bold)
                .foregroundStyle(.white)
            Text("Author: Sanithu Dimunge")
                .foregroundStyle(.black)
        }
    }

}

#Preview {
    CoverPage()
}
