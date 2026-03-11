//
//  PomodoroTimer.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import SwiftUI

enum PomodoroPreset: Int, CaseIterable {
    case short = 25
    case medium = 45
    case long = 60

    var label: String {
        switch self {
        case .short: return "25分钟"
        case .medium: return "45分钟"
        case .long: return "60分钟"
        }
    }

    var minutes: Int { rawValue }
}

@Observable
class PomodoroTimer {
    var isRunning = false
    var isPaused = false
    var timeRemaining: TimeInterval = 0
    var totalTime: TimeInterval = 0
    var currentTodo: Todo?

    private var timer: Timer?
    private var endDate: Date?

    func start(duration: PomodoroPreset, todo: Todo) {
        stop()
        currentTodo = todo
        totalTime = TimeInterval(duration.minutes * 60)
        timeRemaining = totalTime
        endDate = Date().addingTimeInterval(totalTime)
        isRunning = true
        isPaused = false
        startTimer()
    }

    func pause() {
        isPaused = true
        timer?.invalidate()
        timer = nil
    }

    func resume() {
        guard isPaused else { return }
        isPaused = false
        endDate = Date().addingTimeInterval(timeRemaining)
        startTimer()
    }

    func stop() {
        isRunning = false
        isPaused = false
        timer?.invalidate()
        timer = nil
        timeRemaining = 0
        totalTime = 0
        endDate = nil
        currentTodo = nil
    }

    func complete() {
        if let todo = currentTodo {
            todo.pomodoroCount += 1
        }
        stop()
    }

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self, let endDate = self.endDate else { return }

            let remaining = endDate.timeIntervalSinceNow
            if remaining <= 0 {
                self.complete()
            } else {
                self.timeRemaining = remaining
            }
        }
    }

    var progress: Double {
        guard totalTime > 0 else { return 0 }
        return 1.0 - (timeRemaining / totalTime)
    }

    var formattedTime: String {
        let minutes = Int(timeRemaining) / 60
        let seconds = Int(timeRemaining) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
