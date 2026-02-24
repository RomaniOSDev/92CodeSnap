//
//  CodeSnippet.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation

struct CodeSnippet: Identifiable, Codable {
    let id: UUID
    var title: String
    var code: String
    var language: ProgrammingLanguage
    var tags: [String]
    var description: String
    var isFavorite: Bool
    var collectionId: UUID? // ID коллекции, к которой принадлежит сниппет
    let creationDate: Date
    var lastModifiedDate: Date
    var usageCount: Int
    
    init(
        id: UUID = UUID(),
        title: String,
        code: String,
        language: ProgrammingLanguage,
        tags: [String] = [],
        description: String = "",
        isFavorite: Bool = false,
        collectionId: UUID? = nil,
        creationDate: Date = Date(),
        lastModifiedDate: Date = Date(),
        usageCount: Int = 0
    ) {
        self.id = id
        self.title = title
        self.code = code
        self.language = language
        self.tags = tags
        self.description = description
        self.isFavorite = isFavorite
        self.collectionId = collectionId
        self.creationDate = creationDate
        self.lastModifiedDate = lastModifiedDate
        self.usageCount = usageCount
    }
}
