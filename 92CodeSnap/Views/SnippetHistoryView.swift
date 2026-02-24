//
//  SnippetHistoryView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct SnippetHistoryView: View {
    let snippet: CodeSnippet
    @StateObject private var viewModel: SnippetHistoryViewModel
    @State private var showingRestoreAlert = false
    @State private var versionToRestore: SnippetVersion?
    @Environment(\.dismiss) private var dismiss
    
    init(snippet: CodeSnippet) {
        self.snippet = snippet
        _viewModel = StateObject(wrappedValue: SnippetHistoryViewModel(snippetId: snippet.id))
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                if viewModel.versions.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "clock")
                            .font(.system(size: 60))
                            .foregroundColor(.codeKeyword.opacity(0.5))
                        Text("No version history")
                            .foregroundColor(.white.opacity(0.6))
                        Text("Changes will be tracked here")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.4))
                    }
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(viewModel.versions) { version in
                                VersionCard(version: version)
                                    .onTapGesture {
                                        versionToRestore = version
                                        showingRestoreAlert = true
                                    }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Version History")
            .navigationBarTitleDisplayMode(.inline)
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
            .alert("Restore Version", isPresented: $showingRestoreAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Restore", role: .destructive) {
                    if let version = versionToRestore {
                        viewModel.restoreVersion(version)
                        dismiss()
                    }
                }
            } message: {
                Text("This will replace the current version with the selected one. This action cannot be undone.")
            }
        }
    }
}

struct VersionCard: View {
    let version: SnippetVersion
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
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
                        .frame(width: 32, height: 32)
                    
                    Image(systemName: "clock.fill")
                        .foregroundColor(.codeKeyword)
                        .font(.system(size: 14))
                }
                
                Text(version.timestamp, style: .date)
                    .foregroundColor(.white)
                    .font(.headline)
                    .shadow(color: Color.black.opacity(0.2), radius: 2, x: 0, y: 1)
                
                Spacer()
                
                Text(version.timestamp, style: .time)
                    .foregroundColor(.white.opacity(0.6))
                    .font(.caption)
            }
            
            if let note = version.changeNote {
                Text(note)
                    .foregroundColor(.codeString)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        LinearGradient(
                            colors: [
                                Color.codeString.opacity(0.2),
                                Color.codeString.opacity(0.1)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(6)
                    .shadow(color: Color.codeString.opacity(0.2), radius: 2, x: 0, y: 1)
            }
            
            Divider()
                .background(
                    LinearGradient(
                        colors: [
                            Color.codeKeyword.opacity(0.4),
                            Color.codeKeyword.opacity(0.1)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Title: \(version.title)")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.caption)
                
                Text("Language: \(version.language.rawValue)")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.caption)
                
                if !version.tags.isEmpty {
                    Text("Tags: \(version.tags.joined(separator: ", "))")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.caption)
                }
                
                Text(version.code)
                    .foregroundColor(.codeString)
                    .font(.system(.caption, design: .monospaced))
                    .lineLimit(3)
                    .shadow(color: Color.codeString.opacity(0.3), radius: 2, x: 0, y: 1)
            }
        }
        .padding()
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.cardGradient)
                
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.codeKeyword.opacity(0.08),
                                Color.clear
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    LinearGradient(
                        colors: [
                            Color.codeKeyword.opacity(0.4),
                            Color.codeKeyword.opacity(0.1)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1.5
                )
        )
        .cornerRadius(16)
        .cardShadow()
        .depthEffect()
    }
}

#Preview {
    SnippetHistoryView(snippet: CodeSnippet(
        title: "Test",
        code: "test",
        language: .swift
    ))
}
