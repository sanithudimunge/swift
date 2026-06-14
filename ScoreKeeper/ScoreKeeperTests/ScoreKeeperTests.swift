//
//  ScoreKeeperTests.swift
//  ScoreKeeperTests
//
//  Created by Sanithu on 2026-06-12.
//

import Testing
import SwiftUI
@testable import ScoreKeeper

struct ScoreKeeperTests {

    @Test("Reset player scores", arguments: [0, 10, 20])
    @MainActor
    func resetScores(to newValue:Int) async throws {
        var scoreBoard = ScoreBoard(players: [
            Player(color: .purple, name: "Emalsha", score: 20),
            Player(color: .blue, name: "Sanithu", score: 16)
        ])
        scoreBoard.resetScores(to: newValue)
        
        for player in scoreBoard.players {
            #expect(player.score == newValue)
        }
    }
    
    @Test("Highest score wins")
    func highestScoreWins() {
        let scoreBoard = ScoreBoard(
            players: [
                Player(name: "Emalsha", score: 20),
                Player(name: "Sanithu", score: 12),
                Player(name: "David", score: 8)
            ],
            state: .gameOver,
            doesHighestScoreWin: true
        )
        let winners = scoreBoard.winners
        #expect(winners == [Player(name: "Emalsha", score: 20)])
    }
    
    @Test("Lowest score wins")
    func lowestScoreWins() {
        let scoreBoard = ScoreBoard(
            players: [
                Player(name: "Emalsha", score: 20),
                Player(name: "Sanithu", score: 12),
                Player(name: "David", score: 8)
            ],
            state: .gameOver,
            doesHighestScoreWin: false
        )
        let winners = scoreBoard.winners
        #expect(winners == [Player(name: "David", score: 8)])
    }
    
    @Test("Multiple winners can exist")
    func multipleWinners() {
        let scoreBoard = ScoreBoard(
            players: [
                Player(name: "Emalsha", score: 20),
                Player(name: "Sanithu", score: 20)
            ],
            state: .gameOver,
            doesHighestScoreWin: true
        )
        let winners = scoreBoard.winners
        #expect(winners == [
            Player(name: "Emalsha", score: 20),
            Player(name: "Sanithu", score: 20)
        ])
    }

    @Test("Multiple rounds can exist")
    func multipleRounds() {
        let numOfRounds = 3
        let scoreBoard = ScoreBoard(
            players: [
                Player(name: "Emalsha", score: 20),
                Player(name: "Sanithu", score: 20)
            ],
            state: .gameOver,
            doesHighestScoreWin: true
        )
        let winners = scoreBoard.winners
        #expect(winners == [
            Player(name: "Emalsha", score: 20),
            Player(name: "Sanithu", score: 20)
        ])
    }

}
