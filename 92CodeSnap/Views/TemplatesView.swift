//
//  TemplatesView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct TemplatesView: View {
    @StateObject private var viewModel = TemplateViewModel()
    @State private var selectedTemplate: SnippetTemplate?
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Search and Filters
                    VStack(spacing: 12) {
                        // Search
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.codeKeyword)
                                .shadow(color: Color.codeKeyword.opacity(0.5), radius: 4, x: 0, y: 2)
                            
                            TextField("Search templates", text: $viewModel.searchText)
                                .foregroundColor(.white)
                                .accentColor(.codeKeyword)
                                .textInputAutocapitalization(.none)
                                .autocorrectionDisabled()
                        }
                        .padding()
                        .background(
                            ZStack {
                                RoundedRectangle(cornerRadius: 16)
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
                                
                                RoundedRectangle(cornerRadius: 16)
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
                        .cornerRadius(16)
                        .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 4)
                        .padding(.horizontal)
                        
                        // Category Filter
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                Button(action: {
                                    viewModel.selectedCategory = nil
                                }) {
                                    Text("All")
                                        .font(.caption)
                                        .fontWeight(.semibold)
                                        .foregroundColor(viewModel.selectedCategory == nil ? .white : .codeKeyword)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            viewModel.selectedCategory == nil
                                                ? Color.keywordGradient
                                                : LinearGradient(
                                                    colors: [
                                                        Color.codeKeyword.opacity(0.3),
                                                        Color.codeKeyword.opacity(0.15)
                                                    ],
                                                    startPoint: .leading,
                                                    endPoint: .trailing
                                                )
                                        )
                                        .cornerRadius(10)
                                        .shadow(
                                            color: viewModel.selectedCategory == nil ? Color.codeKeyword.opacity(0.4) : Color.clear,
                                            radius: 4,
                                            x: 0,
                                            y: 2
                                        )
                                }
                                
                                ForEach(SnippetTemplate.TemplateCategory.allCases, id: \.self) { category in
                                    Button(action: {
                                        viewModel.selectedCategory = viewModel.selectedCategory == category ? nil : category
                                    }) {
                                        HStack(spacing: 4) {
                                            Image(systemName: category.icon)
                                            Text(category.rawValue)
                                        }
                                        .font(.caption)
                                        .fontWeight(.semibold)
                                        .foregroundColor(viewModel.selectedCategory == category ? .white : .codeKeyword)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            viewModel.selectedCategory == category
                                                ? Color.keywordGradient
                                                : LinearGradient(
                                                    colors: [
                                                        Color.codeKeyword.opacity(0.3),
                                                        Color.codeKeyword.opacity(0.15)
                                                    ],
                                                    startPoint: .leading,
                                                    endPoint: .trailing
                                                )
                                        )
                                        .cornerRadius(10)
                                        .shadow(
                                            color: viewModel.selectedCategory == category ? Color.codeKeyword.opacity(0.4) : Color.clear,
                                            radius: 4,
                                            x: 0,
                                            y: 2
                                        )
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                        
                        // Language Filter
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                Button(action: {
                                    viewModel.selectedLanguage = nil
                                }) {
                                    Text("All Languages")
                                        .font(.caption)
                                        .foregroundColor(viewModel.selectedLanguage == nil ? .white : .codeKeyword)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(viewModel.selectedLanguage == nil ? Color.codeKeyword : Color.codeKeyword.opacity(0.2))
                                        .cornerRadius(8)
                                }
                                
                                ForEach(ProgrammingLanguage.allCases.prefix(10), id: \.self) { language in
                                    Button(action: {
                                        viewModel.selectedLanguage = viewModel.selectedLanguage == language ? nil : language
                                    }) {
                                        ZStack {
                                            if viewModel.selectedLanguage == language {
                                                Circle()
                                                    .fill(Color.keywordGradient)
                                                    .frame(width: 44, height: 44)
                                                    .shadow(color: Color.codeKeyword.opacity(0.5), radius: 8, x: 0, y: 4)
                                            } else {
                                                Circle()
                                                    .fill(
                                                        LinearGradient(
                                                            colors: [
                                                                Color.codeKeyword.opacity(0.3),
                                                                Color.codeKeyword.opacity(0.15)
                                                            ],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        )
                                                    )
                                                    .frame(width: 44, height: 44)
                                            }
                                            
                                            Circle()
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
                                                .frame(width: 44, height: 44)
                                            
                                            Image(systemName: language.icon)
                                                .foregroundColor(.white)
                                                .font(.system(size: 18))
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.top)
                    
                    // Templates List
                    if viewModel.templates.isEmpty {
                        Spacer()
                        VStack(spacing: 16) {
                            Image(systemName: "doc.text")
                                .font(.system(size: 60))
                                .foregroundColor(.codeKeyword.opacity(0.5))
                            Text("No templates found")
                                .foregroundColor(.white.opacity(0.6))
                        }
                        Spacer()
                    } else {
                        ScrollView {
                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ], spacing: 12) {
                                ForEach(viewModel.templates) { template in
                                    TemplateCard(template: template)
                                        .onTapGesture {
                                            selectedTemplate = template
                                        }
                                        .contextMenu {
                                            if !template.isBuiltIn {
                                                Button(role: .destructive, action: {
                                                    viewModel.deleteTemplate(template)
                                                }) {
                                                    Label("Delete", systemImage: "trash")
                                                }
                                            }
                                        }
                                }
                            }
                            .padding()
                        }
                    }
                }
            }
            .navigationTitle("Templates")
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
            .sheet(item: $selectedTemplate) { template in
                EditSnippetView(snippet: viewModel.createSnippetFromTemplate(template))
            }
        }
    }
}

struct TemplateCard: View {
    let template: SnippetTemplate
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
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
                        .frame(width: 36, height: 36)
                    
                    Image(systemName: template.category.icon)
                        .foregroundColor(.codeKeyword)
                        .font(.system(size: 20))
                }
                
                Spacer()
                
                if template.isBuiltIn {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color.codeString.opacity(0.3),
                                        Color.codeString.opacity(0.1)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 24, height: 24)
                        
                        Image(systemName: "star.fill")
                            .foregroundColor(.codeString)
                            .font(.caption)
                    }
                }
            }
            
            Text(template.name)
                .font(.headline)
                .foregroundColor(.white)
                .lineLimit(2)
                .shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 1)
            
            Text(template.language.rawValue)
                .font(.caption)
                .foregroundColor(.codeKeyword)
                .fontWeight(.medium)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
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
                .cornerRadius(6)
                .shadow(color: Color.codeKeyword.opacity(0.2), radius: 2, x: 0, y: 1)
            
            if !template.description.isEmpty {
                Text(template.description)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
                    .lineLimit(2)
            }
            
            Text(template.code)
                .font(.system(.caption2, design: .monospaced))
                .foregroundColor(.codeString)
                .lineLimit(3)
                .shadow(color: Color.codeString.opacity(0.3), radius: 2, x: 0, y: 1)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.cardGradient)
                
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.codeKeyword.opacity(0.1),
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
    TemplatesView()
}
