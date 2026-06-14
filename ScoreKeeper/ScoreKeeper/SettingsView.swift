//
//  SettingsView.swift
//  ScoreKeeper
//
//  Created by Sanithu on 2026-06-12.
//

import SwiftUI

struct SettingsView: View {
    @Binding var doesHighesScoreWin: Bool
    @Binding var startingPoints: Int
    @Binding var numOfRounds: Int
    @Binding var winningPointTotal: Int
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Game Rules")
                .font(.headline)
            Divider()
            Picker("Win condition", selection: $doesHighesScoreWin) {
                Text("Highest Score Wins")
                    .tag(true)
                Text("Lowest Score Wins")
                    .tag(false)
            }
            Picker("Starting points", selection: $startingPoints) {
                Text("0 starting points")
                    .tag(0)
                Text("10 starting points")
                    .tag(10)
                Text("20 starting points")
                    .tag(20)
            }
            Picker("Number of rounds", selection: $numOfRounds) {
                Text("1 round")
                    .tag(1)
                Text("3 rounds")
                    .tag(3)
                Text("5 rounds")
                    .tag(5)
            }
            Picker("Winning point total", selection: $winningPointTotal) {
                Text("20 points").tag(20)
                Text("50 points").tag(50)
                Text("100 points").tag(100)
            }

        }
        .padding()
        .background(.thinMaterial, in: .rect(cornerRadius: 10.0))
    }
}

#Preview {
    @Previewable @State var doesHighesScoreWin = true
    @Previewable @State var startingPoints = 10
    @Previewable @State var numOfRounds = 1
    @Previewable @State var winningPointTotal = 20

    SettingsView(doesHighesScoreWin: $doesHighesScoreWin, startingPoints: $startingPoints, numOfRounds: $numOfRounds, winningPointTotal: $winningPointTotal)
}
