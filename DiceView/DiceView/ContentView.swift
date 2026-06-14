//
//  ContentView.swift
//  DiceView
//
//  Created by Sanithu on 2026-06-09.
//

import SwiftUI

struct ContentView: View {
    @State private var diceList: [Dice] = [
        Dice(),
        Dice(numOfSides: 8),
    ]
    
    
    var body: some View {
        VStack {
            Text("Dice Roller")
                .font(.largeTitle.lowercaseSmallCaps())
                .foregroundStyle(.white)
            
            HStack {
                ForEach(diceList) { dice in
                    DiceView(dice: dice)
                }
            }
            
            HStack {
                Button("Remove Dice", systemImage: "minus.circle.fill") {
                    withAnimation {
                        _ = diceList.removeLast()
                    }
                }
                .disabled(diceList.count == 1)
                
                Button("Add Dice", systemImage: "plus.circle.fill") {
                    withAnimation {
                        diceList.append(Dice())
                    }
                }
                .disabled(diceList.count == 5)
            }
            .symbolRenderingMode(.hierarchical)
            .padding()
            .labelStyle(.iconOnly)
            .font(.title)
            
            HStack {
                Button("4") {
                    withAnimation {
                        diceList.append(Dice(numOfSides: 4))
                    }
                }
                .disabled(diceList.count == 5)

                
                Button("8") {
                    withAnimation {
                        diceList.append(Dice(numOfSides: 8))
                    }
                }
                .disabled(diceList.count == 5)

                Button("12") {
                    withAnimation {
                        diceList.append(Dice(numOfSides: 12))
                    }
                }
                .disabled(diceList.count == 5)

                Button("20") {
                    withAnimation {
                        diceList.append(Dice(numOfSides: 20))
                    }
                }
                .disabled(diceList.count == 5)

            }
            .symbolRenderingMode(.hierarchical)
            .font(.title)
            .buttonStyle(.bordered)
            

            


        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.appBackground)
        .tint(.white)
    }
}

#Preview {
    ContentView()
}
