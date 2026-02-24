//
//  SnippetTemplate.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation

struct SnippetTemplate: Identifiable, Codable {
    let id: UUID
    var name: String
    var code: String
    var language: ProgrammingLanguage
    var description: String
    var category: TemplateCategory
    var isBuiltIn: Bool
    
    enum TemplateCategory: String, CaseIterable, Codable {
        case function = "Function"
        case classStruct = "Class/Struct"
        case loop = "Loop"
        case condition = "Condition"
        case api = "API Call"
        case test = "Test"
        case other = "Other"
        
        var icon: String {
            switch self {
            case .function: return "function"
            case .classStruct: return "square.stack.3d.up"
            case .loop: return "arrow.triangle.2.circlepath"
            case .condition: return "questionmark.circle"
            case .api: return "network"
            case .test: return "checkmark.circle"
            case .other: return "doc"
            }
        }
    }
    
    init(
        id: UUID = UUID(),
        name: String,
        code: String,
        language: ProgrammingLanguage,
        description: String = "",
        category: TemplateCategory = .other,
        isBuiltIn: Bool = false
    ) {
        self.id = id
        self.name = name
        self.code = code
        self.language = language
        self.description = description
        self.category = category
        self.isBuiltIn = isBuiltIn
    }
}
