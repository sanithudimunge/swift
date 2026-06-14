//
//  Dice.swift
//  DiceView
//
//  Created by Sanithu on 2026-06-12.
//

import Foundation
import SwiftUI

struct Dice : Identifiable {
    let id = UUID()
    
    var numOfSides: Int = 6
    var diceColor: Color {
        switch numOfSides {
        case 4:  return .yellow
        case 6:  return .white
        case 8:  return .orange
        case 12: return .pink
        case 20: return .teal
        default: return .white
        }
    }
    
}
