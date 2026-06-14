//
//  ContentView.swift
//  Birthdays
//
//  Created by Sanithu on 2026-06-13.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Query(sort: \Friend.name) private var friends: [Friend]
    @Environment(\.modelContext) private var context
    
    @State private var newName: String = ""
    @State private var newDate: Date = Date.now
    @State private var newNotes: String = ""

    var body: some View {
        NavigationStack {
            List(friends) { friend in
                HStack {
                    HStack {
                        if friend.isBirthdayToday {
                            Image(systemName: "birthday.cake")
                        }
                        Text(friend.name)
                            .bold(friend.isBirthdayToday)
                    }
                    Spacer()
                    Text(friend.birthday, format: .dateTime.month(.wide).day().year())
                }
            }
            .navigationTitle("Birthdays")
            .safeAreaInset(edge: .bottom) {
                VStack(alignment: .center, spacing: 20) {
                    Text("New Birthday")
                        .font(.headline)
                    DatePicker(selection: $newDate, in: Date.distantPast...Date.now, displayedComponents: .date) {
                        TextField("Name", text: $newName)
                            .textFieldStyle(.roundedBorder)
                    }
                    Button("Save") {
                        let newFriend = Friend(name: newName, birthday: newDate, notes: newNotes)
                        context.insert(newFriend)
                        
                        newName = ""
                        newDate = .now
                        newNotes = ""
                    }
                    .bold()
                }
                .padding()
                .background(.bar)
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Friend.self, inMemory: true)
}
