//
//  DiceView.swift
//  DiceView
//
//  Created by Sanithu on 2026-06-09.
//

import SwiftUI

struct DiceView: View {
    let dice: Dice
    @State private var numberOfPips: Int = 1
    
    var body: some View {
        VStack {
            Text("\(numberOfPips)")
                .font(.title)
                .frame(maxWidth: 100, maxHeight: 100)
                .aspectRatio(1, contentMode: .fit)
                .foregroundStyle(.black)
                .background(dice.diceColor)
                .contentShape(Rectangle())
                .onTapGesture {
                    withAnimation {
                        numberOfPips = Int.random(in: 1...dice.numOfSides)
                    }
                }

//            Image(systemName: "die.face.\(numberOfPips).fill")
//                .resizable()
//                .frame(maxWidth: 100, maxHeight: 100)
//                .aspectRatio(1, contentMode: .fit)
//                .foregroundStyle(.black, .white)
//                .contentShape(Rectangle())
//                .onTapGesture {
//                    withAnimation {
//                        numberOfPips = Int.random(in: 1...6)
//                    }
//                }
        }
        .padding()
    }
}

#Preview {
    DiceView(dice: Dice())
        .background(.appBackground)

}
    
