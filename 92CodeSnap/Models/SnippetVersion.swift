//
//  SnippetVersion.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation

struct SnippetVersion: Identifiable, Codable {
    let id: UUID
    let snippetId: UUID
    let title: String
    let code: String
    let language: ProgrammingLanguage
    let tags: [String]
    let description: String
    let timestamp: Date
    let changeNote: String?
    
    init(
        id: UUID = UUID(),
        snippetId: UUID,
        title: String,
        code: String,
        language: ProgrammingLanguage,
        tags: [String],
        description: String,
        timestamp: Date = Date(),
        changeNote: String? = nil
    ) {
        self.id = id
        self.snippetId = snippetId
        self.title = title
        self.code = code
        self.language = language
        self.tags = tags
        self.description = description
        self.timestamp = timestamp
        self.changeNote = changeNote
    }
}
