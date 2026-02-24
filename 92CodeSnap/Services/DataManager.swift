//
//  DataManager.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation
import Combine

class DataManager: ObservableObject {
    static let shared = DataManager()
    
    @Published var snippets: [CodeSnippet] = []
    @Published var collections: [Collection] = []
    @Published var snippetVersions: [SnippetVersion] = []
    @Published var templates: [SnippetTemplate] = []
    
    private let snippetsKey = "CodeSnap_Snippets"
    private let collectionsKey = "CodeSnap_Collections"
    private let versionsKey = "CodeSnap_Versions"
    private let templatesKey = "CodeSnap_Templates"
    
    private init() {
        loadSnippets()
        loadCollections()
        loadVersions()
        loadTemplates()
        createDefaultTemplates()
    }
    
    // MARK: - Snippets
    
    func loadSnippets() {
        if let data = UserDefaults.standard.data(forKey: snippetsKey),
           let decoded = try? JSONDecoder().decode([CodeSnippet].self, from: data) {
            snippets = decoded
        }
    }
    
    func saveSnippets() {
        if let encoded = try? JSONEncoder().encode(snippets) {
            UserDefaults.standard.set(encoded, forKey: snippetsKey)
            UserDefaults.standard.synchronize()
        }
    }
    
    func addSnippet(_ snippet: CodeSnippet) {
        DispatchQueue.main.async {
            self.snippets.append(snippet)
            self.saveSnippetVersion(snippet, changeNote: "Created")
            self.saveSnippets()
        }
    }
    
    func updateSnippet(_ snippet: CodeSnippet, changeNote: String? = nil) {
        DispatchQueue.main.async {
            if let index = self.snippets.firstIndex(where: { $0.id == snippet.id }) {
                var updated = snippet
                updated.lastModifiedDate = Date()
                self.snippets[index] = updated
                self.saveSnippetVersion(updated, changeNote: changeNote ?? "Updated")
                self.saveSnippets()
            }
        }
    }
    
    func deleteSnippet(_ snippet: CodeSnippet) {
        // Синхронно, чтобы список обновился сразу (вызывается из UI на main)
        // Удаляем из коллекций
        collections = collections.map { collection in
            var updated = collection
            updated.snippetIds.removeAll { $0 == snippet.id }
            return updated
        }
        saveCollections()
        
        // Удаляем версии (присваивание для @Published)
        snippetVersions = snippetVersions.filter { $0.snippetId != snippet.id }
        saveVersions()
        
        // Удаляем сниппет (присваивание, чтобы @Published обновил подписчиков)
        snippets = snippets.filter { $0.id != snippet.id }
        saveSnippets()
    }
    
    func toggleFavorite(_ snippet: CodeSnippet) {
        if let index = snippets.firstIndex(where: { $0.id == snippet.id }) {
            snippets[index].isFavorite.toggle()
            saveSnippets()
        }
    }
    
    func incrementUsageCount(_ snippet: CodeSnippet) {
        if let index = snippets.firstIndex(where: { $0.id == snippet.id }) {
            snippets[index].usageCount += 1
            snippets[index].lastModifiedDate = Date()
            saveSnippets()
        }
    }
    
    func duplicateSnippet(_ snippet: CodeSnippet) -> CodeSnippet {
        var duplicated = snippet
        duplicated = CodeSnippet(
            title: "\(snippet.title) (Copy)",
            code: snippet.code,
            language: snippet.language,
            tags: snippet.tags,
            description: snippet.description,
            isFavorite: false,
            collectionId: snippet.collectionId
        )
        addSnippet(duplicated)
        return duplicated
    }
    
    // MARK: - Collections
    
    func loadCollections() {
        if let data = UserDefaults.standard.data(forKey: collectionsKey),
           let decoded = try? JSONDecoder().decode([Collection].self, from: data) {
            collections = decoded
        }
    }
    
    func saveCollections() {
        if let encoded = try? JSONEncoder().encode(collections) {
            UserDefaults.standard.set(encoded, forKey: collectionsKey)
            UserDefaults.standard.synchronize()
        }
    }
    
    func addCollection(_ collection: Collection) {
        DispatchQueue.main.async {
            self.collections.append(collection)
            self.saveCollections()
        }
    }
    
    func updateCollection(_ collection: Collection) {
        DispatchQueue.main.async {
            if let index = self.collections.firstIndex(where: { $0.id == collection.id }) {
                var updated = collection
                updated.lastModifiedDate = Date()
                self.collections[index] = updated
                self.saveCollections()
            }
        }
    }
    
    func deleteCollection(_ collection: Collection) {
        DispatchQueue.main.async {
            // Убираем сниппеты из коллекции
            self.snippets = self.snippets.map { snippet in
                var updated = snippet
                if updated.collectionId == collection.id {
                    updated.collectionId = nil
                }
                return updated
            }
            self.saveSnippets()
            
            self.collections = self.collections.filter { $0.id != collection.id }
            self.saveCollections()
        }
    }
    
    func addSnippetToCollection(_ snippetId: UUID, collectionId: UUID) {
        if let index = snippets.firstIndex(where: { $0.id == snippetId }) {
            snippets[index].collectionId = collectionId
            saveSnippets()
        }
        
        if let collectionIndex = collections.firstIndex(where: { $0.id == collectionId }) {
            var collection = collections[collectionIndex]
            if !collection.snippetIds.contains(snippetId) {
                collection.snippetIds.append(snippetId)
                collections[collectionIndex] = collection
                saveCollections()
            }
        }
    }
    
    func removeSnippetFromCollection(_ snippetId: UUID) {
        if let index = snippets.firstIndex(where: { $0.id == snippetId }) {
            snippets[index].collectionId = nil
            saveSnippets()
        }
        
        collections = collections.map { collection in
            var updated = collection
            updated.snippetIds.removeAll { $0 == snippetId }
            return updated
        }
        saveCollections()
    }
    
    // MARK: - Versions
    
    func loadVersions() {
        if let data = UserDefaults.standard.data(forKey: versionsKey),
           let decoded = try? JSONDecoder().decode([SnippetVersion].self, from: data) {
            snippetVersions = decoded
        }
    }
    
    func saveVersions() {
        if let encoded = try? JSONEncoder().encode(snippetVersions) {
            UserDefaults.standard.set(encoded, forKey: versionsKey)
            UserDefaults.standard.synchronize()
        }
    }
    
    func saveSnippetVersion(_ snippet: CodeSnippet, changeNote: String?) {
        let version = SnippetVersion(
            snippetId: snippet.id,
            title: snippet.title,
            code: snippet.code,
            language: snippet.language,
            tags: snippet.tags,
            description: snippet.description,
            changeNote: changeNote
        )
        snippetVersions.append(version)
        
        // Храним только последние 50 версий для каждого сниппета
        let versionsForSnippet = snippetVersions.filter { $0.snippetId == snippet.id }
        if versionsForSnippet.count > 50 {
            let sorted = versionsForSnippet.sorted { $0.timestamp > $1.timestamp }
            let toRemove = sorted.dropFirst(50)
            snippetVersions.removeAll { version in
                toRemove.contains { $0.id == version.id }
            }
        }
        
        saveVersions()
    }
    
    func getVersions(for snippetId: UUID) -> [SnippetVersion] {
        snippetVersions.filter { $0.snippetId == snippetId }
            .sorted { $0.timestamp > $1.timestamp }
    }
    
    func restoreFromVersion(_ version: SnippetVersion) {
        if let index = snippets.firstIndex(where: { $0.id == version.snippetId }) {
            var snippet = snippets[index]
            snippet.title = version.title
            snippet.code = version.code
            snippet.language = version.language
            snippet.tags = version.tags
            snippet.description = version.description
            snippet.lastModifiedDate = Date()
            updateSnippet(snippet, changeNote: "Restored from version")
        }
    }
    
    // MARK: - Templates
    
    func loadTemplates() {
        if let data = UserDefaults.standard.data(forKey: templatesKey),
           let decoded = try? JSONDecoder().decode([SnippetTemplate].self, from: data) {
            templates = decoded
        }
    }
    
    func saveTemplates() {
        if let encoded = try? JSONEncoder().encode(templates) {
            UserDefaults.standard.set(encoded, forKey: templatesKey)
            UserDefaults.standard.synchronize()
        }
    }
    
    func createDefaultTemplates() {
        if templates.isEmpty {
            let defaultTemplates: [SnippetTemplate] = [
                SnippetTemplate(
                    name: "Swift Function",
                    code: "func functionName(parameter: Type) -> ReturnType {\n    // Implementation\n    return value\n}",
                    language: .swift,
                    description: "Basic Swift function template",
                    category: .function,
                    isBuiltIn: true
                ),
                SnippetTemplate(
                    name: "Swift Class",
                    code: "class ClassName {\n    var property: Type\n    \n    init(property: Type) {\n        self.property = property\n    }\n    \n    func method() {\n        // Implementation\n    }\n}",
                    language: .swift,
                    description: "Swift class template",
                    category: .classStruct,
                    isBuiltIn: true
                ),
                SnippetTemplate(
                    name: "JavaScript Function",
                    code: "function functionName(parameter) {\n    // Implementation\n    return value;\n}",
                    language: .javascript,
                    description: "JavaScript function template",
                    category: .function,
                    isBuiltIn: true
                ),
                SnippetTemplate(
                    name: "Python Function",
                    code: "def function_name(parameter):\n    \"\"\"Function description\"\"\"\n    # Implementation\n    return value",
                    language: .python,
                    description: "Python function template",
                    category: .function,
                    isBuiltIn: true
                ),
                SnippetTemplate(
                    name: "For Loop",
                    code: "for item in collection {\n    // Process item\n}",
                    language: .swift,
                    description: "Basic for loop",
                    category: .loop,
                    isBuiltIn: true
                ),
                SnippetTemplate(
                    name: "If Statement",
                    code: "if condition {\n    // True branch\n} else {\n    // False branch\n}",
                    language: .swift,
                    description: "Conditional statement",
                    category: .condition,
                    isBuiltIn: true
                )
            ]
            
            templates = defaultTemplates
            saveTemplates()
        }
    }
    
    func addTemplate(_ template: SnippetTemplate) {
        templates.append(template)
        saveTemplates()
    }
    
    func deleteTemplate(_ template: SnippetTemplate) {
        if !template.isBuiltIn {
            templates = templates.filter { $0.id != template.id }
            saveTemplates()
        }
    }
    
    func createSnippetFromTemplate(_ template: SnippetTemplate) -> CodeSnippet {
        CodeSnippet(
            title: template.name,
            code: template.code,
            language: template.language,
            description: template.description
        )
    }
    
    // MARK: - General
    
    func clearAllData() {
        snippets = []
        collections = []
        snippetVersions = []
        templates = []
        saveSnippets()
        saveCollections()
        saveVersions()
        saveTemplates()
        createDefaultTemplates()
    }
}
