//
//  Dice.swift
//  ScoreKeeper
//
//  Created by Sanithu on 2026-06-12.
//

import Foundation
import SwiftUI

struct Player: Identifiable {
    let id = UUID()
    
    var color: Color = .gray
    var name: String
    var score: Int = 0
}

extension Player: Equatable {
    static func == (lhs: Player, rhs: Player) -> Bool {
        lhs.name == rhs.name && lhs.score == rhs.score
    }
}
