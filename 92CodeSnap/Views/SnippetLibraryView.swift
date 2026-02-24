//
//  SnippetLibraryView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct SnippetLibraryView: View {
    @StateObject private var viewModel = SnippetLibraryViewModel()
    @State private var showingEditView = false
    @State private var selectedSnippet: CodeSnippet?
    @State private var showingSortOptions = false
    @State private var showingFilters = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.codeBackground.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("CodeSnap")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.codeKeyword)
                            .shadow(color: Color.codeKeyword.opacity(0.5), radius: 8, x: 0, y: 4)
                        
                        Text("\(viewModel.snippets.count) snippets")
                            .font(.subheadline)
                            .foregroundColor(.codeString)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.top)
                    
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.codeKeyword)
                            .shadow(color: Color.codeKeyword.opacity(0.5), radius: 4, x: 0, y: 2)
                        
                        TextField("Search by name, code or tags", text: $viewModel.searchText)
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
                    .padding(.top, 12)
                    
                    // Sort and Filter Buttons
                    HStack(spacing: 12) {
                        Button(action: {
                            showingSortOptions = true
                        }) {
                            HStack {
                                Image(systemName: "arrow.up.arrow.down")
                                Text(viewModel.sortOption.rawValue)
                            }
                            .font(.caption)
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                LinearGradient(
                                    colors: [
                                        Color.codeKeyword.opacity(0.4),
                                        Color.codeKeyword.opacity(0.2)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(10)
                            .shadow(color: Color.codeKeyword.opacity(0.3), radius: 4, x: 0, y: 2)
                        }
                        
                        Button(action: {
                            showingFilters = true
                        }) {
                            HStack {
                                Image(systemName: "line.3.horizontal.decrease.circle")
                                if !viewModel.filterOptions.isEmpty {
                                    Text("\(viewModel.filterOptions.count)")
                                        .font(.caption2)
                                        .foregroundColor(.white)
                                        .padding(4)
                                        .background(
                                            LinearGradient(
                                                colors: [
                                                    Color.codeString,
                                                    Color.codeString.opacity(0.8)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .clipShape(Circle())
                                        .shadow(color: Color.codeString.opacity(0.5), radius: 4, x: 0, y: 2)
                                }
                            }
                            .font(.caption)
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                LinearGradient(
                                    colors: [
                                        Color.codeKeyword.opacity(0.4),
                                        Color.codeKeyword.opacity(0.2)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(10)
                            .shadow(color: Color.codeKeyword.opacity(0.3), radius: 4, x: 0, y: 2)
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.top, 12)
                    
                    // Language Filters
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(ProgrammingLanguage.allCases, id: \.self) { language in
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
                                                .fill(Color.clear)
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
                    .padding(.top, 12)
                    
                    // Snippets Grid
                    if viewModel.snippets.isEmpty {
                        Spacer()
                        VStack(spacing: 16) {
                            Image(systemName: "doc.text")
                                .font(.system(size: 60))
                                .foregroundColor(.codeKeyword.opacity(0.5))
                            Text("No snippets found")
                                .foregroundColor(.white.opacity(0.6))
                        }
                        Spacer()
                    } else {
                        ScrollView {
                            LazyVGrid(columns: [
                                GridItem(.flexible(), spacing: 12),
                                GridItem(.flexible(), spacing: 12)
                            ], spacing: 12) {
                                ForEach(viewModel.snippets) { snippet in
                                    SnippetCard(snippet: snippet)
                                        .onTapGesture {
                                            selectedSnippet = snippet
                                        }
                                        .contextMenu {
                                            Button(action: {
                                                UIPasteboard.general.string = snippet.code
                                                viewModel.copyCode(snippet)
                                            }) {
                                                Label("Copy Code", systemImage: "doc.on.doc")
                                            }
                                            
                                            Button(action: {
                                                viewModel.toggleFavorite(snippet)
                                            }) {
                                                Label(
                                                    snippet.isFavorite ? "Remove from Favorites" : "Add to Favorites",
                                                    systemImage: snippet.isFavorite ? "star.slash" : "star"
                                                )
                                            }
                                            
                                            Button(role: .destructive, action: {
                                                viewModel.deleteSnippet(snippet)
                                            }) {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                            }
                            .padding()
                        }
                    }
                }
            }
            .navigationBarHidden(true)
            .overlay(
                Button(action: {
                    selectedSnippet = nil
                    showingEditView = true
                }) {
                    ZStack {
                        Circle()
                            .fill(Color.keywordGradient)
                            .frame(width: 60, height: 60)
                        
                        Image(systemName: "plus")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
                .floatingShadow()
                .padding(.trailing, 24)
                .padding(.bottom, 24),
                alignment: .bottomTrailing
            )
            .sheet(isPresented: $showingEditView) {
                EditSnippetView(snippet: selectedSnippet)
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
                    .interactiveDismissDisabled(false)
                    .onDisappear {
                        // Принудительно обновляем данные после закрытия
                        viewModel.snippets = DataManager.shared.snippets
                    }
            }
            .sheet(item: $selectedSnippet) { snippet in
                SnippetDetailView(snippet: snippet)
                    .onDisappear {
                        // Список обновляется сразу после закрытия (актуально после удаления)
                        viewModel.refreshSnippets()
                    }
            }
            .sheet(isPresented: $showingSortOptions) {
                SortOptionsView(viewModel: viewModel)
            }
            .sheet(isPresented: $showingFilters) {
                FilterOptionsView(viewModel: viewModel)
            }
        }
    }
}

struct SortOptionsView: View {
    @ObservedObject var viewModel: SnippetLibraryViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                List {
                    Section("Sort By") {
                        ForEach(SortOption.allCases, id: \.self) { option in
                            Button(action: {
                                viewModel.sortOption = option
                            }) {
                                HStack {
                                    Text(option.rawValue)
                                        .foregroundColor(.white)
                                    Spacer()
                                    if viewModel.sortOption == option {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(.codeKeyword)
                                    }
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.white.opacity(0.05))
                    
                    Section("Order") {
                        Button(action: {
                            viewModel.sortAscending.toggle()
                        }) {
                            HStack {
                                Text(viewModel.sortAscending ? "Ascending" : "Descending")
                                    .foregroundColor(.white)
                                Spacer()
                                Image(systemName: viewModel.sortAscending ? "arrow.up" : "arrow.down")
                                    .foregroundColor(.codeKeyword)
                            }
                        }
                    }
                    .listRowBackground(Color.white.opacity(0.05))
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Sort Options")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.codeKeyword)
                }
            }
        }
    }
}

struct FilterOptionsView: View {
    @ObservedObject var viewModel: SnippetLibraryViewModel
    @StateObject private var collectionViewModel = CollectionViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                List {
                    Section("Quick Filters") {
                        Toggle(isOn: Binding(
                            get: { viewModel.filterOptions.contains(.favorite) },
                            set: { if $0 { viewModel.filterOptions.insert(.favorite) } else { viewModel.filterOptions.remove(.favorite) } }
                        )) {
                            HStack {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.codeString)
                                Text("Favorites Only")
                                    .foregroundColor(.white)
                            }
                        }
                        .tint(.codeString)
                    }
                    .listRowBackground(Color.white.opacity(0.05))
                    
                    Section("Collections") {
                        ForEach(collectionViewModel.collections) { collection in
                            Button(action: {
                                if viewModel.selectedCollectionId == collection.id {
                                    viewModel.selectedCollectionId = nil
                                } else {
                                    viewModel.selectedCollectionId = collection.id
                                }
                            }) {
                                HStack {
                                    Image(systemName: collection.icon)
                                        .foregroundColor(Color(hex: collection.color))
                                    Text(collection.name)
                                        .foregroundColor(.white)
                                    Spacer()
                                    if viewModel.selectedCollectionId == collection.id {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(.codeKeyword)
                                    }
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.white.opacity(0.05))
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Clear All") {
                        viewModel.filterOptions.removeAll()
                        viewModel.selectedCollectionId = nil
                    }
                    .foregroundColor(.codeString)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.codeKeyword)
                }
            }
        }
    }
}

struct SnippetCard: View {
    let snippet: CodeSnippet
    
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
                    
                    Image(systemName: snippet.language.icon)
                        .foregroundColor(.codeKeyword)
                        .font(.system(size: 20))
                }
                
                Spacer()
                
                if snippet.isFavorite {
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
                            .font(.system(size: 12))
                    }
                }
                
                if snippet.usageCount > 0 {
                    HStack(spacing: 4) {
                        Image(systemName: "repeat")
                            .foregroundColor(.codeKeyword)
                            .font(.system(size: 12))
                        Text("\(snippet.usageCount)")
                            .font(.caption2)
                            .foregroundColor(.codeKeyword)
                    }
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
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
                    .cornerRadius(6)
                }
            }
            
            Text(snippet.title)
                .font(.headline)
                .foregroundColor(.white)
                .lineLimit(2)
                .shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 1)
            
            Text(snippet.code.components(separatedBy: .newlines).first ?? "")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(.codeString)
                .lineLimit(2)
                .shadow(color: Color.codeString.opacity(0.3), radius: 2, x: 0, y: 1)
            
            if !snippet.tags.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 4) {
                        ForEach(snippet.tags.prefix(3), id: \.self) { tag in
                            Text(tag)
                                .font(.caption2)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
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
                                .foregroundColor(.codeKeyword)
                                .cornerRadius(4)
                                .shadow(color: Color.codeKeyword.opacity(0.2), radius: 2, x: 0, y: 1)
                        }
                    }
                }
            }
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
    SnippetLibraryView()
}
