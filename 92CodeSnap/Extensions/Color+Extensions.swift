//
//  Color+Extensions.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

extension Color {
    static let codeBackground = Color(red: 0.1, green: 0.17, blue: 0.22) // #1A2C38
    static let codeKeyword = Color(red: 0.08, green: 0.46, blue: 0.88) // #1475E1
    static let codeString = Color(red: 0.09, green: 1.0, blue: 0.09) // #16FF16
    
    // Градиенты
    static var keywordGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.08, green: 0.46, blue: 0.88),
                Color(red: 0.12, green: 0.55, blue: 0.95)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var stringGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.09, green: 1.0, blue: 0.09),
                Color(red: 0.15, green: 1.0, blue: 0.25)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var cardGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.12, green: 0.20, blue: 0.26),
                Color(red: 0.08, green: 0.14, blue: 0.18)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.1, green: 0.17, blue: 0.22),
                Color(red: 0.08, green: 0.12, blue: 0.16)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

// Модификаторы для теней и объема
extension View {
    func cardShadow() -> some View {
        self.shadow(color: Color.black.opacity(0.3), radius: 8, x: 0, y: 4)
            .shadow(color: Color.codeKeyword.opacity(0.1), radius: 12, x: 0, y: 6)
    }
    
    func buttonShadow() -> some View {
        self.shadow(color: Color.codeKeyword.opacity(0.4), radius: 8, x: 0, y: 4)
            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
    }
    
    func floatingShadow() -> some View {
        self.shadow(color: Color.black.opacity(0.4), radius: 16, x: 0, y: 8)
            .shadow(color: Color.codeKeyword.opacity(0.2), radius: 20, x: 0, y: 10)
    }
    
    func depthEffect() -> some View {
        self.overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.1),
                            Color.white.opacity(0.05)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
    }
}
