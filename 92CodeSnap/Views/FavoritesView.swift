//
//  FavoritesView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct FavoritesView: View {
    @StateObject private var dataManager = DataManager.shared
    @State private var selectedSnippet: CodeSnippet?
    @State private var showingEditView = false
    
    var favoriteSnippets: [CodeSnippet] {
        dataManager.snippets.filter { $0.isFavorite }
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                if favoriteSnippets.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "star")
                            .font(.system(size: 60))
                            .foregroundColor(.codeString.opacity(0.5))
                        Text("No favorites yet")
                            .foregroundColor(.white.opacity(0.6))
                        Text("Add snippets to favorites to see them here")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.4))
                            .multilineTextAlignment(.center)
                    }
                } else {
                    ScrollView {
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 12),
                            GridItem(.flexible(), spacing: 12)
                        ], spacing: 12) {
                            ForEach(favoriteSnippets) { snippet in
                                SnippetCard(snippet: snippet)
                                    .onTapGesture {
                                        selectedSnippet = snippet
                                    }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Favorites")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.codeString)
                        .shadow(color: Color.codeString.opacity(0.5), radius: 8, x: 0, y: 4)
                }
            }
            .sheet(item: $selectedSnippet) { snippet in
                SnippetDetailView(snippet: snippet)
            }
        }
    }
}

#Preview {
    FavoritesView()
}
