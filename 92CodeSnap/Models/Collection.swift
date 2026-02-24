//
//  Collection.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation

struct Collection: Identifiable, Codable {
    let id: UUID
    var name: String
    var description: String
    var color: String // Hex color
    var icon: String // SF Symbol name
    var snippetIds: [UUID]
    let creationDate: Date
    var lastModifiedDate: Date
    
    init(
        id: UUID = UUID(),
        name: String,
        description: String = "",
        color: String = "#1475E1",
        icon: String = "folder.fill",
        snippetIds: [UUID] = [],
        creationDate: Date = Date(),
        lastModifiedDate: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.color = color
        self.icon = icon
        self.snippetIds = snippetIds
        self.creationDate = creationDate
        self.lastModifiedDate = lastModifiedDate
    }
}
