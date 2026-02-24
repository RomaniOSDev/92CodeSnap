//
//  EditSnippetView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct EditSnippetView: View {
    @StateObject private var viewModel: EditSnippetViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var focusedField: Field?
    
    enum Field {
        case title, code, tags, description
    }
    
    init(snippet: CodeSnippet? = nil) {
        _viewModel = StateObject(wrappedValue: EditSnippetViewModel(snippet: snippet))
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Title Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Title")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            TextField("map function", text: $viewModel.title)
                                .foregroundColor(.white)
                                .accentColor(.codeKeyword)
                                .padding(12)
                                .background(
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(
                                                LinearGradient(
                                                    colors: [
                                                        Color.white.opacity(0.15),
                                                        Color.white.opacity(0.05)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                        
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(
                                                LinearGradient(
                                                    colors: [
                                                        Color.codeKeyword.opacity(0.3),
                                                        Color.codeKeyword.opacity(0.1)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1
                                            )
                                    }
                                )
                                .cornerRadius(12)
                                .textInputAutocapitalization(.none)
                                .autocorrectionDisabled()
                                .submitLabel(.next)
                                .focused($focusedField, equals: .title)
                                .onSubmit {
                                    focusedField = .code
                                }
                                .textFieldStyle(.plain)
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                        }
                        .padding(.horizontal)
                        .padding(.top)
                        
                        // Language Picker
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Language")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            Picker("Language", selection: $viewModel.language) {
                                ForEach(ProgrammingLanguage.allCases, id: \.self) { language in
                                    HStack {
                                        Image(systemName: language.icon)
                                        Text(language.rawValue)
                                    }
                                    .tag(language)
                                }
                            }
                            .pickerStyle(.menu)
                            .tint(.codeKeyword)
                            .padding()
                            .background(
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color.white.opacity(0.15),
                                                    Color.white.opacity(0.05)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                    
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(
                                            LinearGradient(
                                                colors: [
                                                    Color.codeKeyword.opacity(0.3),
                                                    Color.codeKeyword.opacity(0.1)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            ),
                                            lineWidth: 1
                                        )
                                }
                            )
                            .cornerRadius(12)
                            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                        }
                        .padding(.horizontal)
                        
                        // Code Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Code")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            ZStack(alignment: .topLeading) {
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
                                    .frame(minHeight: 200)
                                    .overlay(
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
                                    )
                                    .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 4)
                                
                                if viewModel.code.isEmpty {
                                    Text("Paste or write code...")
                                        .foregroundColor(.white.opacity(0.5))
                                        .padding(.leading, 12)
                                        .padding(.top, 8)
                                        .allowsHitTesting(false)
                                }
                                
                                TextEditor(text: $viewModel.code)
                                    .foregroundColor(.white)
                                    .font(.system(.body, design: .monospaced))
                                    .scrollContentBackground(.hidden)
                                    .frame(minHeight: 200)
                                    .padding(8)
                                    .accentColor(.codeKeyword)
                                    .textInputAutocapitalization(.none)
                                    .autocorrectionDisabled()
                                    .focused($focusedField, equals: .code)
                            }
                            .cornerRadius(12)
                        }
                        .padding(.horizontal)
                        
                        // Tags
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Tags (comma separated)")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            TextField("algorithm, sorting, array", text: $viewModel.tagsString)
                                .foregroundColor(.white)
                                .accentColor(.codeKeyword)
                                .padding(12)
                                .background(
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(
                                                LinearGradient(
                                                    colors: [
                                                        Color.white.opacity(0.15),
                                                        Color.white.opacity(0.05)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                        
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(
                                                LinearGradient(
                                                    colors: [
                                                        Color.codeKeyword.opacity(0.3),
                                                        Color.codeKeyword.opacity(0.1)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1
                                            )
                                    }
                                )
                                .cornerRadius(12)
                                .textInputAutocapitalization(.none)
                                .autocorrectionDisabled()
                                .submitLabel(.next)
                                .focused($focusedField, equals: .tags)
                                .onSubmit {
                                    focusedField = .description
                                }
                                .textFieldStyle(.plain)
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                            
                            if !viewModel.tags.isEmpty {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 8) {
                                        ForEach(viewModel.tags, id: \.self) { tag in
                                            HStack(spacing: 4) {
                                                Text(tag)
                                                    .foregroundColor(.codeKeyword)
                                                    .fontWeight(.medium)
                                                Button(action: {
                                                    viewModel.tagsString = viewModel.tags
                                                        .filter { $0 != tag }
                                                        .joined(separator: ", ")
                                                }) {
                                                    Image(systemName: "xmark.circle.fill")
                                                        .foregroundColor(.codeKeyword)
                                                }
                                            }
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(
                                                LinearGradient(
                                                    colors: [
                                                        Color.codeKeyword.opacity(0.3),
                                                        Color.codeKeyword.opacity(0.15)
                                                    ],
                                                    startPoint: .leading,
                                                    endPoint: .trailing
                                                )
                                            )
                                            .cornerRadius(8)
                                            .shadow(color: Color.codeKeyword.opacity(0.2), radius: 2, x: 0, y: 1)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                        
                        // Description
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Description")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            TextField("What does this code do...", text: $viewModel.description, axis: .vertical)
                                .foregroundColor(.white)
                                .accentColor(.codeKeyword)
                                .lineLimit(3...6)
                                .padding(12)
                                .background(
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(
                                                LinearGradient(
                                                    colors: [
                                                        Color.white.opacity(0.15),
                                                        Color.white.opacity(0.05)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                        
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(
                                                LinearGradient(
                                                    colors: [
                                                        Color.codeKeyword.opacity(0.3),
                                                        Color.codeKeyword.opacity(0.1)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1
                                            )
                                    }
                                )
                                .cornerRadius(12)
                                .textInputAutocapitalization(.sentences)
                                .submitLabel(.done)
                                .focused($focusedField, equals: .description)
                                .onSubmit {
                                    focusedField = nil
                                }
                                .textFieldStyle(.plain)
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                        }
                        .padding(.horizontal)
                        
                        // Collection Picker
                        if !viewModel.collections.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Collection")
                                    .foregroundColor(.codeKeyword)
                                    .font(.headline)
                                
                                Picker("Collection", selection: $viewModel.selectedCollectionId) {
                                    Text("None").tag(UUID?.none)
                                    ForEach(viewModel.collections, id: \.id) { collection in
                                        HStack {
                                            Image(systemName: collection.icon)
                                                .foregroundColor(Color(hex: collection.color))
                                            Text(collection.name)
                                        }
                                        .tag(UUID?.some(collection.id))
                                    }
                                }
                                .pickerStyle(.menu)
                                .tint(.codeKeyword)
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(8)
                            }
                            .padding(.horizontal)
                        }
                        
                        // Favorite Toggle
                        Toggle(isOn: $viewModel.isFavorite) {
                            Text("Add to Favorites")
                                .foregroundColor(.codeKeyword)
                        }
                        .tint(.codeString)
                        .padding(.horizontal)
                        
                        .padding(.bottom, 32)
                    }
                }
            }
            .navigationTitle(viewModel.editingSnippet == nil ? "New Snippet" : "Edit Snippet")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.codeString)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        viewModel.save()
                        // Небольшая задержка для гарантии сохранения
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            dismiss()
                        }
                    }
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.keywordGradient)
                    .cornerRadius(10)
                    .buttonShadow()
                }
            }
        }
    }
}

#Preview {
    EditSnippetView()
}
