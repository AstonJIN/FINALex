//
//  PomodoroService.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import Foundation
import SwiftUI
import Combine

class PomodoroService: ObservableObject {
    static let shared = PomodoroService()

    @Published var isRunning = false
    @Published var isBreak = false
    @Published var timeRemaining: TimeInterval = 0
    @Published var totalTime: TimeInterval = 1500 // 25 minutes default
    @Published var completedPomodoros = 0

    var workDuration: Int = 1500 // 25 minutes in seconds
    var breakDuration: Int = 300 // 5 minutes in seconds

    private var timer: Timer?
    private var endDate: Date?

    private init() {}

    func start() {
        if !isRunning {
            totalTime = TimeInterval(isBreak ? breakDuration : workDuration)
            timeRemaining = totalTime
            endDate = Date().addingTimeInterval(totalTime)
        }
        isRunning = true
        startTimer()
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }

    func reset() {
        isRunning = false
        isBreak = false
        timer?.invalidate()
        timer = nil
        totalTime = TimeInterval(workDuration)
        timeRemaining = totalTime
        endDate = nil
    }

    func skip() {
        timer?.invalidate()
        timer = nil

        if !isBreak {
            completedPomodoros += 1
        }

        isBreak.toggle()
        totalTime = TimeInterval(isBreak ? breakDuration : workDuration)
        timeRemaining = totalTime

        if isRunning {
            endDate = Date().addingTimeInterval(totalTime)
            startTimer()
        }
    }

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self, let endDate = self.endDate else { return }

            let remaining = endDate.timeIntervalSinceNow
            if remaining <= 0 {
                self.timerCompleted()
            } else {
                self.timeRemaining = remaining
            }
        }
    }

    private func timerCompleted() {
        timer?.invalidate()
        timer = nil

        if !isBreak {
            completedPomodoros += 1
        }

        isBreak.toggle()
        totalTime = TimeInterval(isBreak ? breakDuration : workDuration)
        timeRemaining = totalTime

        if isRunning {
            endDate = Date().addingTimeInterval(totalTime)
            startTimer()
        }
    }

    var progress: Double {
        guard totalTime > 0 else { return 0 }
        return 1.0 - (timeRemaining / totalTime)
    }

    var timeString: String {
        let minutes = Int(timeRemaining) / 60
        let seconds = Int(timeRemaining) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
