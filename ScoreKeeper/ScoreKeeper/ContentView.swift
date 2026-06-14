//
//  ContentView.swift
//  ScoreKeeper
//
//  Created by Sanithu on 2026-06-12.
//

import SwiftUI


struct ContentView: View {
    let palette: [Color] = [.red, .orange, .yellow, .green, .blue, .purple, .pink, .gray, .black, .white]
    
    @State private var scoreBoard = ScoreBoard()
    @State private var startingPoints = 0

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Score Keeper")
                    .font(.title)
                    .bold()
                Spacer()
                EditButton()
            }
            .padding(.bottom)
            
            SettingsView(doesHighesScoreWin: $scoreBoard.doesHighestScoreWin, startingPoints: $startingPoints, numOfRounds: $scoreBoard.numOfRounds, winningPointTotal: $scoreBoard.winningPointTotal)
                .disabled(scoreBoard.state != .setup)

            List {
                Group {
                    switch scoreBoard.state {
                    case .setup: Text("Set up your Players")
                    case .playing: Text("Playing: Round \(scoreBoard.currentRound)")
                    case .gameOver: Text("Game Over!")
                    }
                }
                .font(.title2)
                .foregroundStyle(.secondary)
                
                HStack {
                    Text("Player")
                        .gridColumnAlignment(.leading)
                    Spacer()
                    Text("Score")
                        .opacity(scoreBoard.state == .setup ? 0 : 1.0)

                }
                .font(.headline)
                
                ForEach($scoreBoard.players) { $player in
                    HStack {
                        Circle()
                            .frame(width: 20)
                            .foregroundStyle(player.color)
                        TextField("Name", text: $player.name)
                            .disabled(scoreBoard.state != .setup)
                        
                        if scoreBoard.winners.contains(player) {
                            Image(systemName: "crown.fill")
                                .foregroundStyle(player.color)
                        }

                        Text("\(player.score)")
                            .opacity(scoreBoard.state == .setup ? 0 : 1.0)

                        Spacer()
                        Stepper("\(player.score)", value: $player.score, in: 0...20
                        )
                            .labelsHidden()
                            .opacity(scoreBoard.state == .setup ? 0 : 1.0)
                            .disabled(scoreBoard.state != .playing)
                    }
                }
                .onMove { source, destination in
                    scoreBoard.players.move(fromOffsets: source, toOffset: destination)
                }
                .onDelete { offsets in
                    scoreBoard.players.remove(atOffsets: offsets)
                }
                .alignmentGuide(.listRowSeparatorLeading) { _ in 0 }


            }
            .onChange(of: scoreBoard.players.map { $0.score }) {
                scoreBoard.checkForPointWin()
            }
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .padding(.vertical)


            HStack {
                Button("Add Player", systemImage: "plus") {
                    scoreBoard.players.append(Player(
                        color: palette.randomElement() ?? .gray,
                        name: "",
                        score: 0
                    ))
                }
                .opacity(scoreBoard.state != .setup ? 0 : 1.0)
                
                Spacer()
                
                Group {
                    switch scoreBoard.state {
                    case .setup:
                        Button("Start Game", systemImage: "play.fill") {
                            // FIXED: No longer overwriting with a stale view state variable
                            scoreBoard.currentRound = 1
                            scoreBoard.state = .playing
                            scoreBoard.resetScores(to: startingPoints)
                        }
                    case .playing:
                        Button(action: {
                            scoreBoard.endRound()
                        }) {
                            Label(
                                scoreBoard.isLastRound ? "End Game" : "End Round",
                                systemImage: scoreBoard.isLastRound ? "flag.checkered" : "forward.fill"
                            )
                        }
                    case .gameOver:
                        Button("Reset Game", systemImage: "arrow.counterclockwise") {
                            scoreBoard.resetGame()
                        }
                    }
                }
                .buttonStyle(.glassProminent)
                .controlSize(.large)
            }
            .padding(.horizontal)
        }
        .padding()
    }
}


#Preview {
    ContentView()
}

