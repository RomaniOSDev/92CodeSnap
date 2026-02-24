//
//  SnippetHistoryViewModel.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation
import Combine

class SnippetHistoryViewModel: ObservableObject {
    @Published var versions: [SnippetVersion] = []
    
    private let dataManager = DataManager.shared
    private let snippetId: UUID
    
    init(snippetId: UUID) {
        self.snippetId = snippetId
        loadVersions()
    }
    
    func loadVersions() {
        versions = dataManager.getVersions(for: snippetId)
    }
    
    func restoreVersion(_ version: SnippetVersion) {
        dataManager.restoreFromVersion(version)
        loadVersions()
    }
}
