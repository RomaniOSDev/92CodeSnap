//
//  TemplateViewModel.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation
import Combine

class TemplateViewModel: ObservableObject {
    @Published var templates: [SnippetTemplate] = []
    @Published var selectedCategory: SnippetTemplate.TemplateCategory? = nil
    @Published var selectedLanguage: ProgrammingLanguage? = nil
    @Published var searchText: String = ""
    
    private let dataManager = DataManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        dataManager.$templates
            .combineLatest($selectedCategory, $selectedLanguage, $searchText)
            .map { templates, category, language, search in
                var filtered = templates
                
                if let category = category {
                    filtered = filtered.filter { $0.category == category }
                }
                
                if let language = language {
                    filtered = filtered.filter { $0.language == language }
                }
                
                if !search.isEmpty {
                    let lowerSearch = search.lowercased()
                    filtered = filtered.filter {
                        $0.name.lowercased().contains(lowerSearch) ||
                        $0.description.lowercased().contains(lowerSearch) ||
                        $0.code.lowercased().contains(lowerSearch)
                    }
                }
                
                return filtered
            }
            .assign(to: &$templates)
    }
    
    func createSnippetFromTemplate(_ template: SnippetTemplate) -> CodeSnippet {
        dataManager.createSnippetFromTemplate(template)
    }
    
    func deleteTemplate(_ template: SnippetTemplate) {
        dataManager.deleteTemplate(template)
    }
}
