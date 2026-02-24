//
//  ContentView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    var body: some View {
        Group {
            if hasCompletedOnboarding {
                TabView {
                    SnippetLibraryView()
                        .tabItem {
                            Label("Library", systemImage: "books.vertical")
                        }
                    
                    CollectionsView()
                        .tabItem {
                            Label("Collections", systemImage: "folder.fill")
                        }
                    
                    TemplatesView()
                        .tabItem {
                            Label("Templates", systemImage: "doc.text.fill")
                        }
                    
                    FavoritesView()
                        .tabItem {
                            Label("Favorites", systemImage: "star.fill")
                        }
                    
                    CodeStatsView()
                        .tabItem {
                            Label("Statistics", systemImage: "chart.bar")
                        }
                    
                    SettingsView()
                        .tabItem {
                            Label("Settings", systemImage: "gearshape.fill")
                        }
                }
                .tint(.codeKeyword)
                .preferredColorScheme(.dark)
            } else {
                OnboardingView(isPresented: $hasCompletedOnboarding)
            }
        }
    }
}

#Preview {
    ContentView()
}
