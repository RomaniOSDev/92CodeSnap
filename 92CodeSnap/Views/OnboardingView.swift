//
//  OnboardingView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 17.02.2026.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var isPresented: Bool
    @State private var currentPage = 0
    
    var body: some View {
        ZStack {
            Color.backgroundGradient.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Page Content
                TabView(selection: $currentPage) {
                    OnboardingPageView(
                        title: "Organize Your Code",
                        description: "Store and manage all your code snippets in one place. Quick access to your favorite pieces of code.",
                        imageName: "books.vertical.fill",
                        pageIndex: 0
                    )
                    .tag(0)
                    
                    OnboardingPageView(
                        title: "Smart Collections",
                        description: "Organize snippets by projects, languages, or topics. Find what you need instantly with powerful search.",
                        imageName: "folder.fill",
                        pageIndex: 1
                    )
                    .tag(1)
                    
                    OnboardingPageView(
                        title: "Ready Templates",
                        description: "Start coding faster with pre-built templates. Customize and save your own templates for future use.",
                        imageName: "doc.text.fill",
                        pageIndex: 2
                    )
                    .tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .indexViewStyle(.page(backgroundDisplayMode: .always))
                
                // Page Indicator
                HStack(spacing: 8) {
                    ForEach(0..<3) { index in
                        Circle()
                            .fill(index == currentPage ? Color.codeKeyword : Color.white.opacity(0.3))
                            .frame(width: index == currentPage ? 24 : 8, height: 8)
                            .animation(.spring(response: 0.3), value: currentPage)
                    }
                }
                .padding(.top, 24)
                .padding(.bottom, 16)
                
                // Navigation Buttons
                HStack(spacing: 16) {
                    if currentPage > 0 {
                        Button(action: {
                            withAnimation {
                                currentPage -= 1
                            }
                        }) {
                            Text("Previous")
                                .foregroundColor(.codeKeyword)
                                .fontWeight(.semibold)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.white.opacity(0.1))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(Color.codeKeyword.opacity(0.5), lineWidth: 1)
                                        )
                                )
                        }
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        if currentPage < 2 {
                            withAnimation {
                                currentPage += 1
                            }
                        } else {
                            // Завершаем онбординг - устанавливаем true, чтобы показать основное приложение
                            withAnimation {
                                isPresented = true
                            }
                        }
                    }) {
                        Text(currentPage < 2 ? "Next" : "Get Started")
                            .foregroundColor(.white)
                            .fontWeight(.semibold)
                            .padding(.horizontal, 32)
                            .padding(.vertical, 12)
                            .background(
                                LinearGradient(
                                    colors: [Color.codeKeyword, Color.codeKeyword.opacity(0.8)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(12)
                            .shadow(color: Color.codeKeyword.opacity(0.4), radius: 8, x: 0, y: 4)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
    }
}

struct OnboardingPageView: View {
    let title: String
    let description: String
    let imageName: String
    let pageIndex: Int
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            // Icon
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.codeKeyword.opacity(0.3),
                                Color.codeKeyword.opacity(0.1)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 200, height: 200)
                    .shadow(color: Color.codeKeyword.opacity(0.5), radius: 20, x: 0, y: 10)
                
                Image(systemName: imageName)
                    .font(.system(size: 80))
                    .foregroundColor(.codeKeyword)
            }
            .padding(.bottom, 16)
            
            // Title
            Text(title)
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
            
            // Description
            Text(description)
                .font(.system(size: 18))
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
                .lineSpacing(4)
            
            Spacer()
        }
        .padding(.top, 60)
    }
}

#Preview {
    OnboardingView(isPresented: .constant(true))
}
