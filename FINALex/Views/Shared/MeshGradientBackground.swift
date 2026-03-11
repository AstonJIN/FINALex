//
//  MeshGradientBackground.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI

struct MeshGradientBackground: View {
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ZStack {
            // 浅色模式：使用系统背景
            if colorScheme == .light {
                Color.clear
                    .ignoresSafeArea()
            } else {
                // 深色模式：深灰黑色背景
                Color(red: 0.05, green: 0.05, blue: 0.05)
                    .ignoresSafeArea()

                // MeshGradient 彩色光晕层（macOS 26+ 原生支持）
                if #available(macOS 26.0, *) {
                    MeshGradient(
                        width: 3, height: 3,
                        points: [
                            .init(0,   0),   .init(0.5, 0),   .init(1,   0),
                            .init(0,   0.5), .init(0.5, 0.5), .init(1,   0.5),
                            .init(0,   1),   .init(0.5, 1),   .init(1,   1)
                        ],
                        colors: [
                            Color(red: 0.08, green: 0.08, blue: 0.08),
                            Color(red: 0.06, green: 0.06, blue: 0.06),
                            Color(red: 0.07, green: 0.07, blue: 0.07),
                            Color(red: 0.06, green: 0.06, blue: 0.06),
                            Color(red: 0.05, green: 0.05, blue: 0.05),
                            Color(red: 0.06, green: 0.06, blue: 0.06),
                            Color(red: 0.07, green: 0.07, blue: 0.07),
                            Color(red: 0.06, green: 0.06, blue: 0.06),
                            Color(red: 0.08, green: 0.08, blue: 0.08),
                        ]
                    )
                    .ignoresSafeArea()
                    .opacity(0.8)
                } else {
                    // macOS 25 及以下的降级方案：使用线性渐变
                    LinearGradient(
                        colors: [
                            Color(red: 0.08, green: 0.08, blue: 0.08),
                            Color(red: 0.05, green: 0.05, blue: 0.05),
                            Color(red: 0.07, green: 0.07, blue: 0.07)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .ignoresSafeArea()
                    .opacity(0.8)
                }
            }
        }
    }
}
