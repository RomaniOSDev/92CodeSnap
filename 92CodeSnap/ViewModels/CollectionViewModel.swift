//
//  CollectionViewModel.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation
import Combine

class CollectionViewModel: ObservableObject {
    @Published var collections: [Collection] = []
    @Published var snippets: [CodeSnippet] = []
    
    private let dataManager = DataManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        dataManager.$collections
            .assign(to: &$collections)
        
        dataManager.$snippets
            .assign(to: &$snippets)
    }
    
    func snippetsForCollection(_ collectionId: UUID) -> [CodeSnippet] {
        snippets.filter { $0.collectionId == collectionId }
    }
    
    func addCollection(_ collection: Collection) {
        dataManager.addCollection(collection)
    }
    
    func updateCollection(_ collection: Collection) {
        dataManager.updateCollection(collection)
    }
    
    func deleteCollection(_ collection: Collection) {
        dataManager.deleteCollection(collection)
    }
    
    func addSnippetToCollection(_ snippetId: UUID, collectionId: UUID) {
        dataManager.addSnippetToCollection(snippetId, collectionId: collectionId)
    }
    
    func removeSnippetFromCollection(_ snippetId: UUID) {
        dataManager.removeSnippetFromCollection(snippetId)
    }
}
