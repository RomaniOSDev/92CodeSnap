//
//  ProgrammingLanguage.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation

enum ProgrammingLanguage: String, CaseIterable, Codable {
    case swift = "Swift"
    case python = "Python"
    case javascript = "JavaScript"
    case typescript = "TypeScript"
    case java = "Java"
    case kotlin = "Kotlin"
    case cpp = "C++"
    case csharp = "C#"
    case go = "Go"
    case rust = "Rust"
    case php = "PHP"
    case ruby = "Ruby"
    case html = "HTML"
    case css = "CSS"
    case sql = "SQL"
    case bash = "Bash"
    case yaml = "YAML"
    case json = "JSON"
    case markdown = "Markdown"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .swift: return "swift"
        case .python: return "p.circle.fill"
        case .javascript: return "j.square.fill"
        case .typescript: return "t.square"
        case .java: return "cup.and.saucer.fill"
        case .kotlin: return "k.square"
        case .cpp: return "c.square"
        case .csharp: return "c.square.fill"
        case .go: return "g.circle"
        case .rust: return "hammer.fill"
        case .php: return "p.square"
        case .ruby: return "r.square"
        case .html: return "chevron.left.forwardslash.chevron.right"
        case .css: return "paintbrush.fill"
        case .sql: return "server.rack"
        case .bash: return "terminal.fill"
        case .yaml: return "doc.text"
        case .json: return "curlybraces"
        case .markdown: return "textformat"
        case .other: return "doc"
        }
    }
}
