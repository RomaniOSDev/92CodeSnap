//
//  SnippetDetailView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct SnippetDetailView: View {
    @State var snippet: CodeSnippet
    @State private var showingEditView = false
    @State private var showingDeleteAlert = false
    @State private var showingHistory = false
    @Environment(\.dismiss) private var dismiss
    
    @StateObject private var dataManager = DataManager.shared
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Header
                        HStack(alignment: .top) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                Color.codeKeyword.opacity(0.4),
                                                Color.codeKeyword.opacity(0.2)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 70, height: 70)
                                    .shadow(color: Color.codeKeyword.opacity(0.5), radius: 12, x: 0, y: 6)
                                
                                Image(systemName: snippet.language.icon)
                                    .font(.system(size: 36))
                                    .foregroundColor(.codeKeyword)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text(snippet.title)
                                    .font(.largeTitle)
                                    .bold()
                                    .foregroundColor(.white)
                                    .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
                                
                                Text(snippet.language.rawValue)
                                    .font(.subheadline)
                                    .foregroundColor(.codeKeyword)
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(
                                        LinearGradient(
                                            colors: [
                                                Color.codeKeyword.opacity(0.25),
                                                Color.codeKeyword.opacity(0.1)
                                            ],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(
                                                LinearGradient(
                                                    colors: [
                                                        Color.codeKeyword.opacity(0.6),
                                                        Color.codeKeyword.opacity(0.3)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1.5
                                            )
                                    )
                                    .cornerRadius(8)
                                    .shadow(color: Color.codeKeyword.opacity(0.3), radius: 4, x: 0, y: 2)
                            }
                            
                            Spacer()
                        }
                        .padding()
                        
                        // Code Block
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Code")
                                .font(.headline)
                                .foregroundColor(.codeKeyword)
                            
                            VStack(alignment: .leading, spacing: 8) {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    Text(snippet.code)
                                        .font(.system(.body, design: .monospaced))
                                        .foregroundColor(.white)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 1)
                                }
                                
                                HStack(spacing: 16) {
                                    Button(action: {
                                        UIPasteboard.general.string = snippet.code
                                        dataManager.incrementUsageCount(snippet)
                                        snippet = dataManager.snippets.first { $0.id == snippet.id } ?? snippet
                                    }) {
                                        HStack {
                                            Image(systemName: "doc.on.doc")
                                            Text("Copy")
                                        }
                                        .foregroundColor(.codeKeyword)
                                        .fontWeight(.semibold)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            LinearGradient(
                                                colors: [
                                                    Color.codeKeyword.opacity(0.2),
                                                    Color.codeKeyword.opacity(0.1)
                                                ],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .cornerRadius(8)
                                        .shadow(color: Color.codeKeyword.opacity(0.3), radius: 4, x: 0, y: 2)
                                    }
                                    
                                    ShareLink(item: snippet.code) {
                                        HStack {
                                            Image(systemName: "square.and.arrow.up")
                                            Text("Share")
                                        }
                                        .foregroundColor(.codeKeyword)
                                        .fontWeight(.semibold)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            LinearGradient(
                                                colors: [
                                                    Color.codeKeyword.opacity(0.2),
                                                    Color.codeKeyword.opacity(0.1)
                                                ],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .cornerRadius(8)
                                        .shadow(color: Color.codeKeyword.opacity(0.3), radius: 4, x: 0, y: 2)
                                    }
                                }
                            }
                            .padding()
                            .background(
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color.white.opacity(0.08),
                                                    Color.white.opacity(0.03)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                    
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(
                                            LinearGradient(
                                                colors: [
                                                    Color.codeKeyword.opacity(0.2),
                                                    Color.codeKeyword.opacity(0.05)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            ),
                                            lineWidth: 1
                                        )
                                }
                            )
                            .cornerRadius(12)
                            .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 4)
                            .depthEffect()
                        }
                        .padding(.horizontal)
                        
                        // Tags
                        if !snippet.tags.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Tags")
                                    .font(.headline)
                                    .foregroundColor(.codeKeyword)
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 8) {
                                        ForEach(snippet.tags, id: \.self) { tag in
                                            Text(tag)
                                                .font(.subheadline)
                                                .foregroundColor(.codeKeyword)
                                                .fontWeight(.medium)
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 6)
                                                .background(
                                                    LinearGradient(
                                                        colors: [
                                                            Color.codeKeyword.opacity(0.25),
                                                            Color.codeKeyword.opacity(0.1)
                                                        ],
                                                        startPoint: .leading,
                                                        endPoint: .trailing
                                                    )
                                                )
                                                .cornerRadius(8)
                                                .shadow(color: Color.codeKeyword.opacity(0.3), radius: 4, x: 0, y: 2)
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                        
                        // Description
                        if !snippet.description.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Description")
                                    .font(.headline)
                                    .foregroundColor(.codeKeyword)
                                
                                Text(snippet.description)
                                    .foregroundColor(.white)
                            }
                            .padding(.horizontal)
                        }
                        
                        // Metadata
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "calendar")
                                    .foregroundColor(.codeKeyword)
                                Text("Created: \(snippet.creationDate, style: .date)")
                                    .foregroundColor(.white)
                            }
                            
                            HStack {
                                Image(systemName: "pencil")
                                    .foregroundColor(.codeKeyword)
                                Text("Modified: \(snippet.lastModifiedDate, style: .date)")
                                    .foregroundColor(.white)
                            }
                            
                            if snippet.usageCount > 0 {
                                HStack {
                                    Image(systemName: "repeat")
                                        .foregroundColor(.codeString)
                                    Text("Used \(snippet.usageCount) times")
                                        .foregroundColor(.codeString)
                                }
                            }
                        }
                        .font(.subheadline)
                        .padding(.horizontal)
                        
                        // Action Buttons
                        VStack(spacing: 12) {
                            HStack(spacing: 12) {
                                Button(action: {
                                    showingEditView = true
                                }) {
                                    Text("Edit")
                                        .foregroundColor(.white)
                                        .fontWeight(.semibold)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.keywordGradient)
                                        .cornerRadius(14)
                                        .buttonShadow()
                                }
                                
                                Button(action: {
                                    showingHistory = true
                                }) {
                                    HStack {
                                        Image(systemName: "clock")
                                        Text("History")
                                    }
                                    .foregroundColor(.codeKeyword)
                                    .fontWeight(.semibold)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        ZStack {
                                            RoundedRectangle(cornerRadius: 14)
                                                .fill(
                                                    LinearGradient(
                                                        colors: [
                                                            Color.codeKeyword.opacity(0.15),
                                                            Color.codeKeyword.opacity(0.05)
                                                        ],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    )
                                                )
                                            
                                            RoundedRectangle(cornerRadius: 14)
                                                .stroke(
                                                    LinearGradient(
                                                        colors: [
                                                            Color.codeKeyword.opacity(0.6),
                                                            Color.codeKeyword.opacity(0.3)
                                                        ],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    ),
                                                    lineWidth: 2
                                                )
                                        }
                                    )
                                    .cornerRadius(14)
                                    .shadow(color: Color.codeKeyword.opacity(0.2), radius: 4, x: 0, y: 2)
                                }
                            }
                            
                            HStack(spacing: 12) {
                                Button(action: {
                                    UIPasteboard.general.string = snippet.code
                                    dataManager.incrementUsageCount(snippet)
                                    snippet = dataManager.snippets.first { $0.id == snippet.id } ?? snippet
                                }) {
                                    Text("Copy Code")
                                        .foregroundColor(.codeKeyword)
                                        .fontWeight(.semibold)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(
                                            ZStack {
                                                RoundedRectangle(cornerRadius: 14)
                                                    .fill(
                                                        LinearGradient(
                                                            colors: [
                                                                Color.codeKeyword.opacity(0.15),
                                                                Color.codeKeyword.opacity(0.05)
                                                            ],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        )
                                                    )
                                                
                                                RoundedRectangle(cornerRadius: 14)
                                                    .stroke(
                                                        LinearGradient(
                                                            colors: [
                                                                Color.codeKeyword.opacity(0.6),
                                                                Color.codeKeyword.opacity(0.3)
                                                            ],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        ),
                                                        lineWidth: 2
                                                    )
                                            }
                                        )
                                        .cornerRadius(14)
                                        .shadow(color: Color.codeKeyword.opacity(0.2), radius: 4, x: 0, y: 2)
                                }
                                
                                Button(action: {
                                    let duplicated = dataManager.duplicateSnippet(snippet)
                                    snippet = duplicated
                                }) {
                                    HStack {
                                        Image(systemName: "doc.on.doc")
                                        Text("Duplicate")
                                    }
                                    .foregroundColor(.codeString)
                                    .fontWeight(.semibold)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        ZStack {
                                            RoundedRectangle(cornerRadius: 14)
                                                .fill(
                                                    LinearGradient(
                                                        colors: [
                                                            Color.codeString.opacity(0.15),
                                                            Color.codeString.opacity(0.05)
                                                        ],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    )
                                                )
                                            
                                            RoundedRectangle(cornerRadius: 14)
                                                .stroke(
                                                    LinearGradient(
                                                        colors: [
                                                            Color.codeString.opacity(0.6),
                                                            Color.codeString.opacity(0.3)
                                                        ],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    ),
                                                    lineWidth: 2
                                                )
                                        }
                                    )
                                    .cornerRadius(14)
                                    .shadow(color: Color.codeString.opacity(0.2), radius: 4, x: 0, y: 2)
                                }
                            }
                            
                            Button(action: {
                                showingDeleteAlert = true
                            }) {
                                Text("Delete")
                                    .foregroundColor(.codeString)
                                    .fontWeight(.semibold)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        RoundedRectangle(cornerRadius: 14)
                                            .fill(Color.codeString.opacity(0.1))
                                    )
                                    .cornerRadius(14)
                                    .shadow(color: Color.codeString.opacity(0.1), radius: 2, x: 0, y: 1)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 32)
                    }
                }
            }
            .navigationBarHidden(true)
            .overlay(
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 30))
                        .foregroundColor(.codeKeyword)
                        .background(Color.codeBackground)
                        .clipShape(Circle())
                }
                .padding(),
                alignment: .topTrailing
            )
            .sheet(isPresented: $showingEditView) {
                EditSnippetView(snippet: snippet)
                    .onDisappear {
                        // Принудительно обновляем данные
                        DispatchQueue.main.async {
                            if let updated = dataManager.snippets.first(where: { $0.id == snippet.id }) {
                                snippet = updated
                            }
                        }
                    }
            }
            .sheet(isPresented: $showingHistory) {
                SnippetHistoryView(snippet: snippet)
            }
            .alert("Delete Snippet", isPresented: $showingDeleteAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    dataManager.deleteSnippet(snippet)
                    dismiss()
                }
            } message: {
                Text("Are you sure you want to delete this snippet?")
            }
        }
    }
}

#Preview {
    SnippetDetailView(snippet: CodeSnippet(
        title: "Map Function",
        code: "let numbers = [1, 2, 3]\nlet doubled = numbers.map { $0 * 2 }",
        language: .swift,
        tags: ["array", "map"],
        description: "Doubles each element in an array"
    ))
}
