//
//  SnippetLibraryViewModel.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation
import Combine
import UIKit

enum SortOption: String, CaseIterable {
    case dateCreated = "Date Created"
    case dateModified = "Last Modified"
    case usageCount = "Usage Count"
    case title = "Title"
    case language = "Language"
}

enum FilterOption: Hashable {
    case favorite
    case collection(UUID)
    case tag(String)
}

class SnippetLibraryViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var selectedLanguage: ProgrammingLanguage? = nil
    @Published var snippets: [CodeSnippet] = []
    @Published var sortOption: SortOption = .dateModified
    @Published var sortAscending: Bool = false
    @Published var filterOptions: Set<FilterOption> = []
    @Published var selectedCollectionId: UUID? = nil
    
    private let dataManager = DataManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Подписываемся на изменения
        dataManager.$snippets
            .sink { [weak self] _ in
                self?.refreshSnippets()
            }
            .store(in: &cancellables)
        
        $searchText
            .sink { [weak self] _ in
                self?.refreshSnippets()
            }
            .store(in: &cancellables)
        
        $selectedLanguage
            .sink { [weak self] _ in
                self?.refreshSnippets()
            }
            .store(in: &cancellables)
        
        $sortOption
            .sink { [weak self] _ in
                self?.refreshSnippets()
            }
            .store(in: &cancellables)
        
        $sortAscending
            .sink { [weak self] _ in
                self?.refreshSnippets()
            }
            .store(in: &cancellables)
        
        $filterOptions
            .sink { [weak self] _ in
                self?.refreshSnippets()
            }
            .store(in: &cancellables)
        
        $selectedCollectionId
            .sink { [weak self] _ in
                self?.refreshSnippets()
            }
            .store(in: &cancellables)
        
        // Первоначальное обновление
        refreshSnippets()
    }
    
    /// Принудительно пересчитать список из DataManager (фильтры, поиск, сортировка).
    func refreshSnippets() {
        var filtered = dataManager.snippets
        
        if let language = selectedLanguage {
            filtered = filtered.filter { $0.language == language }
        }
        if let collectionId = selectedCollectionId {
            filtered = filtered.filter { $0.collectionId == collectionId }
        }
        if filterOptions.contains(.favorite) {
            filtered = filtered.filter { $0.isFavorite }
        }
        for filter in filterOptions {
            if case .tag(let tag) = filter {
                filtered = filtered.filter { $0.tags.contains(tag) }
            }
        }
        if !searchText.isEmpty {
            let lowerSearch = searchText.lowercased()
            filtered = filtered.filter { snippet in
                snippet.title.lowercased().contains(lowerSearch) ||
                snippet.code.lowercased().contains(lowerSearch) ||
                snippet.tags.contains { $0.lowercased().contains(lowerSearch) }
            }
        }
        snippets = sortSnippets(filtered, option: sortOption, ascending: sortAscending)
    }
    
    private func sortSnippets(_ snippets: [CodeSnippet], option: SortOption, ascending: Bool) -> [CodeSnippet] {
        let sorted: [CodeSnippet]
        
        switch option {
        case .dateCreated:
            sorted = snippets.sorted { ascending ? $0.creationDate < $1.creationDate : $0.creationDate > $1.creationDate }
        case .dateModified:
            sorted = snippets.sorted { ascending ? $0.lastModifiedDate < $1.lastModifiedDate : $0.lastModifiedDate > $1.lastModifiedDate }
        case .usageCount:
            sorted = snippets.sorted { ascending ? $0.usageCount < $1.usageCount : $0.usageCount > $1.usageCount }
        case .title:
            sorted = snippets.sorted { ascending ? $0.title < $1.title : $0.title > $1.title }
        case .language:
            sorted = snippets.sorted { ascending ? $0.language.rawValue < $1.language.rawValue : $0.language.rawValue > $1.language.rawValue }
        }
        
        return sorted
    }
    
    func toggleFilter(_ filter: FilterOption) {
        if filterOptions.contains(filter) {
            filterOptions.remove(filter)
        } else {
            filterOptions.insert(filter)
        }
    }
    
    func deleteSnippet(_ snippet: CodeSnippet) {
        dataManager.deleteSnippet(snippet)
        refreshSnippets()
    }
    
    func toggleFavorite(_ snippet: CodeSnippet) {
        dataManager.toggleFavorite(snippet)
    }
    
    func copyCode(_ snippet: CodeSnippet) {
        UIPasteboard.general.string = snippet.code
        dataManager.incrementUsageCount(snippet)
    }
}
