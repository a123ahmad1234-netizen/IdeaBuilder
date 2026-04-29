//
//  Untitled 2.swift
//  IdeaBuilder
//
//  Created by Ahmad alali on 28/04/1447 AH.
//

import SwiftUI

struct PomodoroView: View {
    @StateObject var timer = PomodoroManager()

    var body: some View {
        VStack(spacing: 20) {
            Text(formatTime(timer.remainingSeconds))
                .font(.system(size: 48, weight: .bold))
            
            HStack {
                Button(timer.isRunning ? "Pause" : "Start") {
                    timer.isRunning ? timer.stop() : timer.start()
                }
                .buttonStyle(.borderedProminent)
                
                Button("Reset") { timer.reset() }
                    .buttonStyle(.bordered)
            }

            Stepper("Focus: \(timer.focusMinutes) min",
                    value: $timer.focusMinutes,
                    in: 5...90,
                    step: 5,
                    onEditingChanged: { _ in timer.reset() })

            Text("Today: \(timer.dailyCount) Pomodoros 🔥")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
    }

    func formatTime(_ seconds: Int) -> String {
        String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }
    
}
