//
//  CodeStatsViewModel.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation
import Combine

class CodeStatsViewModel: ObservableObject {
    @Published var snippets: [CodeSnippet] = []
    
    private let dataManager = DataManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        dataManager.$snippets
            .assign(to: &$snippets)
    }
    
    var totalSnippets: Int {
        snippets.count
    }
    
    var totalLanguages: Int {
        Set(snippets.map { $0.language }).count
    }
    
    var favoriteCount: Int {
        snippets.filter { $0.isFavorite }.count
    }
    
    var totalCopies: Int {
        snippets.reduce(0) { $0 + $1.usageCount }
    }
    
    var languageDistribution: [(language: ProgrammingLanguage, count: Int)] {
        let grouped = Dictionary(grouping: snippets, by: { $0.language })
        return grouped.map { (language: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
    }
    
    var tagCloud: [(tag: String, count: Int)] {
        var tagCounts: [String: Int] = [:]
        snippets.forEach { snippet in
            snippet.tags.forEach { tag in
                tagCounts[tag, default: 0] += 1
            }
        }
        return tagCounts.map { (tag: $0.key, count: $0.value) }
            .sorted { $0.count > $1.count }
    }
    
    var recentlyUsed: [CodeSnippet] {
        snippets.filter { $0.usageCount > 0 }
            .sorted { $0.usageCount > $1.usageCount }
            .prefix(10)
            .map { $0 }
    }
    
    // Расширенная статистика
    
    var snippetsByDate: [(date: Date, count: Int)] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: snippets) { snippet in
            calendar.startOfDay(for: snippet.creationDate)
        }
        return grouped.map { (date: $0.key, count: $0.value.count) }
            .sorted { $0.date > $1.date }
            .prefix(30)
            .map { $0 }
    }
    
    var usageByDate: [(date: Date, count: Int)] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        var usageCounts: [Date: Int] = [:]
        
        // Симулируем использование по датам на основе lastModifiedDate
        snippets.forEach { snippet in
            let date = calendar.startOfDay(for: snippet.lastModifiedDate)
            if date <= today {
                usageCounts[date, default: 0] += snippet.usageCount
            }
        }
        
        return usageCounts.map { (date: $0.key, count: $0.value) }
            .sorted { $0.date > $1.date }
            .prefix(30)
            .map { $0 }
    }
    
    var topSnippets: [CodeSnippet] {
        snippets.sorted { $0.usageCount > $1.usageCount }
            .prefix(10)
            .map { $0 }
    }
    
    var averageUsagePerSnippet: Double {
        guard !snippets.isEmpty else { return 0 }
        return Double(totalCopies) / Double(snippets.count)
    }
    
    var snippetsCreatedThisWeek: Int {
        let calendar = Calendar.current
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        return snippets.filter { $0.creationDate >= weekAgo }.count
    }
    
    var snippetsCreatedThisMonth: Int {
        let calendar = Calendar.current
        let monthAgo = calendar.date(byAdding: .month, value: -1, to: Date()) ?? Date()
        return snippets.filter { $0.creationDate >= monthAgo }.count
    }
    
    var mostActiveDay: String {
        let calendar = Calendar.current
        let weekdays = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
        let grouped = Dictionary(grouping: snippets) { snippet in
            calendar.component(.weekday, from: snippet.creationDate)
        }
        
        if let maxDay = grouped.max(by: { $0.value.count < $1.value.count }) {
            return weekdays[maxDay.key - 1]
        }
        return "N/A"
    }
}
