//
//  BirthdaysApp.swift
//  Birthdays
//
//  Created by Sanithu on 2026-06-13.
//

import SwiftUI
import SwiftData

@main
struct BirthdaysApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Friend.self)
        }
    }
}
