//
//  PomodoroView.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI

struct PomodoroView: View {
    @StateObject private var timer = PomodoroService.shared
    @State private var workMinutes: Double = 25
    @State private var breakMinutes: Double = 5

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            // 大圆形计时器
            ZStack {
                Circle()
                    .stroke(Color(.systemGray5), lineWidth: 12)
                    .frame(width: 260, height: 260)

                Circle()
                    .trim(from: 0, to: timer.progress)
                    .stroke(
                        timer.isBreak ? Color.green : Color.red,
                        style: StrokeStyle(lineWidth: 12, lineCap: .round)
                    )
                    .frame(width: 260, height: 260)
                    .rotationEffect(.degrees(-90))
                    .animation(.linear(duration: 1), value: timer.progress)

                VStack(spacing: 8) {
                    Text(timer.isBreak ? "休息" : "专注")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(.secondary)
                    Text(timer.timeString)
                        .font(.system(size: 56, weight: .bold, design: .monospaced))
                    Text("第 \(timer.completedPomodoros) 个番茄")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                }
            }

            // 控制按钮
            HStack(spacing: 40) {
                Button {
                    timer.reset()
                } label: {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                }

                Button {
                    timer.isRunning ? timer.pause() : timer.start()
                } label: {
                    Image(systemName: timer.isRunning ? "pause.fill" : "play.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(.white)
                        .frame(width: 72, height: 72)
                        .background(Color.red, in: Circle())
                }

                Button {
                    timer.skip()
                } label: {
                    Image(systemName: "forward.end.fill")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            // 时长设置
            VStack(spacing: 16) {
                Divider()
                HStack {
                    Text("专注 \(Int(workMinutes)) 分钟")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                        .frame(width: 100, alignment: .leading)
                    Slider(value: $workMinutes, in: 15...60, step: 5)
                        .onChange(of: workMinutes) { _, newValue in
                            timer.workDuration = Int(newValue) * 60
                        }
                }
                HStack {
                    Text("休息 \(Int(breakMinutes)) 分钟")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                        .frame(width: 100, alignment: .leading)
                    Slider(value: $breakMinutes, in: 5...15, step: 5)
                        .onChange(of: breakMinutes) { _, newValue in
                            timer.breakDuration = Int(newValue) * 60
                        }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 20)
        }
        .navigationTitle("番茄钟")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PomodoroView()
    }
}
