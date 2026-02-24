//
//  EditSnippetViewModel.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation
import Combine

class EditSnippetViewModel: ObservableObject {
    @Published var title: String = ""
    @Published var code: String = ""
    @Published var language: ProgrammingLanguage = .swift
    @Published var tagsString: String = ""
    @Published var description: String = ""
    @Published var isFavorite: Bool = false
    @Published var selectedCollectionId: UUID? = nil
    
    private let dataManager = DataManager.shared
    var editingSnippet: CodeSnippet?
    
    var collections: [Collection] {
        dataManager.collections
    }
    
    init(snippet: CodeSnippet? = nil) {
        if let snippet = snippet {
            editingSnippet = snippet
            title = snippet.title
            code = snippet.code
            language = snippet.language
            tagsString = snippet.tags.joined(separator: ", ")
            description = snippet.description
            isFavorite = snippet.isFavorite
            selectedCollectionId = snippet.collectionId
        }
    }
    
    var tags: [String] {
        tagsString.split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
    }
    
    func save() {
        let tagsArray = tags
        
        if let existing = editingSnippet {
            var updated = existing
            updated.title = title
            updated.code = code
            updated.language = language
            updated.tags = tagsArray
            updated.description = description
            updated.isFavorite = isFavorite
            updated.collectionId = selectedCollectionId
            updated.lastModifiedDate = Date()
            dataManager.updateSnippet(updated, changeNote: "Updated")
        } else {
            let newSnippet = CodeSnippet(
                title: title,
                code: code,
                language: language,
                tags: tagsArray,
                description: description,
                isFavorite: isFavorite,
                collectionId: selectedCollectionId
            )
            dataManager.addSnippet(newSnippet)
        }
    }
}
