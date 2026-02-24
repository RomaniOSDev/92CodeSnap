//
//  CollectionDetailView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct CollectionDetailView: View {
    @State var collection: Collection
    @StateObject private var viewModel = CollectionViewModel()
    @State private var selectedSnippet: CodeSnippet?
    @Environment(\.dismiss) private var dismiss
    
    var snippets: [CodeSnippet] {
        viewModel.snippetsForCollection(collection.id)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                if snippets.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: collection.icon)
                            .font(.system(size: 60))
                            .foregroundColor(Color(hex: collection.color).opacity(0.5))
                        Text("No snippets in this collection")
                            .foregroundColor(.white.opacity(0.6))
                        Text("Add snippets to this collection from the library")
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
                            ForEach(snippets) { snippet in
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
            .navigationTitle(collection.name)
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.codeKeyword)
                    }
                }
            }
            .sheet(item: $selectedSnippet) { snippet in
                SnippetDetailView(snippet: snippet)
            }
        }
    }
}

#Preview {
    CollectionDetailView(collection: Collection(name: "Swift Tips"))
}
