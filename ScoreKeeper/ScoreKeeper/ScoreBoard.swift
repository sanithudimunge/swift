//
//  ScoreBoard.swift
//  ScoreKeeper
//
//  Created by Sanithu on 2026-06-12.
//

import Foundation
import SwiftUI

struct ScoreBoard {
    var players: [Player] = [
        Player(color: .purple, name: "Emalsha", score: 8),
        Player(color: .blue, name: "Sanithu", score: 7),
        Player(color: .green, name: "Ben", score: 6)
    ]
    
    var state = GameState.setup
    var doesHighestScoreWin: Bool = true
    var numOfRounds: Int = 1
    var currentRound: Int = 1
    var winningPointTotal: Int = 20

    
    var isLastRound: Bool {
            currentRound >= max(1, numOfRounds)
        }
    var winners: [Player] {
        guard state == .gameOver else { return [] }
        
        var winningScore = 0
        if doesHighestScoreWin {
            winningScore = Int.min
            for player in players {
                winningScore = max(player.score, winningScore)
            }
        } else {
            winningScore = Int.max
            for player in players {
                winningScore = min(player.score, winningScore)
            }
        }
        
        return players.filter { player in
            player.score == winningScore
        }
    }
    
    mutating func checkForPointWin() {
        guard state == .playing else { return }
        let triggered = doesHighestScoreWin
            ? players.contains { $0.score >= winningPointTotal }
            : players.contains { $0.score <= winningPointTotal }
        if triggered {
            state = .gameOver
        }
    }

    mutating func resetScores(to NewValue: Int = 0) {
        for index in 0..<players.count {
            players[index].score = NewValue
        }
    }
    
    mutating func endRound() {
        if isLastRound {
            state = .gameOver
        } else {
            currentRound += 1
        }
    }
    mutating func resetGame() {
        state = .setup
        currentRound = 1
    }
}
