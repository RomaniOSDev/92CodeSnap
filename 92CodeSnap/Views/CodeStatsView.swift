//
//  CodeStatsView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct CodeStatsView: View {
    @StateObject private var viewModel = CodeStatsViewModel()
    @State private var selectedSnippet: CodeSnippet?
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Header
                        Text("Statistics")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.codeKeyword)
                            .shadow(color: Color.codeKeyword.opacity(0.5), radius: 8, x: 0, y: 4)
                            .padding(.horizontal)
                            .padding(.top)
                        
                        // KPI Cards
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 16) {
                            KPICard(
                                title: "Total Snippets",
                                value: "\(viewModel.totalSnippets)",
                                color: .codeKeyword
                            )
                            
                            KPICard(
                                title: "Languages",
                                value: "\(viewModel.totalLanguages)",
                                color: .codeKeyword
                            )
                            
                            KPICard(
                                title: "Favorites",
                                value: "\(viewModel.favoriteCount)",
                                color: .codeString
                            )
                            
                            KPICard(
                                title: "Copies",
                                value: "\(viewModel.totalCopies)",
                                color: .codeKeyword
                            )
                        }
                        .padding(.horizontal)
                        
                        // Language Distribution
                        if !viewModel.languageDistribution.isEmpty {
                            VStack(alignment: .leading, spacing: 16) {
                                Text("Language Distribution")
                                    .font(.headline)
                                    .foregroundColor(.codeKeyword)
                                    .padding(.horizontal)
                                
                                VStack(alignment: .leading, spacing: 12) {
                                    ForEach(viewModel.languageDistribution.prefix(10), id: \.language) { item in
                                        LanguageBar(
                                            language: item.language,
                                            count: item.count,
                                            maxCount: viewModel.languageDistribution.first?.count ?? 1
                                        )
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        // Popular Tags
                        if !viewModel.tagCloud.isEmpty {
                            VStack(alignment: .leading, spacing: 16) {
                                Text("Popular Tags")
                                    .font(.headline)
                                    .foregroundColor(.codeKeyword)
                                    .padding(.horizontal)
                                
                                TagCloudView(tags: viewModel.tagCloud)
                                    .padding(.horizontal)
                            }
                        }
                        
                        // Recently Used
                        if !viewModel.recentlyUsed.isEmpty {
                            VStack(alignment: .leading, spacing: 16) {
                                Text("Recently Used")
                                    .font(.headline)
                                    .foregroundColor(.codeKeyword)
                                    .padding(.horizontal)
                                
                                VStack(spacing: 12) {
                                    ForEach(viewModel.recentlyUsed.prefix(5)) { snippet in
                                        RecentlyUsedRow(snippet: snippet)
                                            .onTapGesture {
                                                selectedSnippet = snippet
                                            }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        // Extended Statistics
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Extended Statistics")
                                .font(.headline)
                                .foregroundColor(.codeKeyword)
                                .padding(.horizontal)
                            
                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ], spacing: 16) {
                                ExtendedStatCard(
                                    title: "This Week",
                                    value: "\(viewModel.snippetsCreatedThisWeek)",
                                    icon: "calendar",
                                    color: .codeKeyword
                                )
                                
                                ExtendedStatCard(
                                    title: "This Month",
                                    value: "\(viewModel.snippetsCreatedThisMonth)",
                                    icon: "calendar.badge.clock",
                                    color: .codeString
                                )
                                
                                ExtendedStatCard(
                                    title: "Avg Usage",
                                    value: String(format: "%.1f", viewModel.averageUsagePerSnippet),
                                    icon: "chart.bar.fill",
                                    color: .codeKeyword
                                )
                                
                                ExtendedStatCard(
                                    title: "Most Active",
                                    value: viewModel.mostActiveDay,
                                    icon: "clock.fill",
                                    color: .codeString
                                )
                            }
                            .padding(.horizontal)
                        }
                        
                        // Top Snippets
                        if !viewModel.topSnippets.isEmpty {
                            VStack(alignment: .leading, spacing: 16) {
                                Text("Top Snippets")
                                    .font(.headline)
                                    .foregroundColor(.codeKeyword)
                                    .padding(.horizontal)
                                
                                VStack(spacing: 12) {
                                    ForEach(viewModel.topSnippets.prefix(5)) { snippet in
                                        TopSnippetRow(snippet: snippet, rank: viewModel.topSnippets.firstIndex(where: { $0.id == snippet.id }) ?? 0)
                                            .onTapGesture {
                                                selectedSnippet = snippet
                                            }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                    .padding(.bottom, 32)
                }
            }
            .navigationBarHidden(true)
            .sheet(item: $selectedSnippet) { snippet in
                SnippetDetailView(snippet: snippet)
            }
        }
    }
}

struct ExtendedStatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var gradient: LinearGradient {
        if color == .codeString {
            return Color.stringGradient
        } else {
            return Color.keywordGradient
        }
    }
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                color.opacity(0.3),
                                color.opacity(0.1)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 50, height: 50)
                    .shadow(color: color.opacity(0.3), radius: 8, x: 0, y: 4)
                
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(color)
            }
            
            Text(value)
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.white)
                .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
            
            Text(title)
                .font(.caption)
                .foregroundColor(color)
                .fontWeight(.medium)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.cardGradient)
                
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [
                                color.opacity(0.12),
                                color.opacity(0.04)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    LinearGradient(
                        colors: [
                            color.opacity(0.4),
                            color.opacity(0.15)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1.5
                )
        )
        .cornerRadius(16)
        .cardShadow()
        .depthEffect()
    }
}

struct TopSnippetRow: View {
    let snippet: CodeSnippet
    let rank: Int
    
    var body: some View {
        HStack {
            ZStack {
                Circle()
                    .fill(Color.keywordGradient)
                    .frame(width: 36, height: 36)
                    .shadow(color: Color.codeKeyword.opacity(0.4), radius: 6, x: 0, y: 3)
                
                Text("#\(rank + 1)")
                    .font(.headline)
                    .foregroundColor(.white)
            }
            
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.codeKeyword.opacity(0.3),
                                Color.codeKeyword.opacity(0.1)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 40, height: 40)
                
                Image(systemName: snippet.language.icon)
                    .foregroundColor(.codeKeyword)
                    .font(.system(size: 20))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(snippet.title)
                    .foregroundColor(.white)
                    .font(.headline)
                    .shadow(color: Color.black.opacity(0.2), radius: 2, x: 0, y: 1)
                
                HStack {
                    Image(systemName: "repeat")
                        .foregroundColor(.codeString)
                        .font(.caption)
                    Text("\(snippet.usageCount) uses")
                        .foregroundColor(.codeString)
                        .font(.caption)
                        .fontWeight(.medium)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.codeKeyword.opacity(0.5))
                .font(.system(size: 14, weight: .semibold))
        }
        .padding()
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.cardGradient)
                
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.codeKeyword.opacity(0.08),
                                Color.clear
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            }
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(
                    LinearGradient(
                        colors: [
                            Color.codeKeyword.opacity(0.3),
                            Color.codeKeyword.opacity(0.1)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.15), radius: 6, x: 0, y: 3)
        .depthEffect()
    }
}

struct KPICard: View {
    let title: String
    let value: String
    let color: Color
    
    var gradient: LinearGradient {
        if color == .codeString {
            return Color.stringGradient
        } else {
            return Color.keywordGradient
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(value)
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(.white)
                .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
            
            Text(title)
                .font(.caption)
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.cardGradient)
                
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [
                                color.opacity(0.15),
                                color.opacity(0.05)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    LinearGradient(
                        colors: [
                            color.opacity(0.5),
                            color.opacity(0.2)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1.5
                )
        )
        .cornerRadius(16)
        .cardShadow()
        .depthEffect()
    }
}

struct LanguageBar: View {
    let language: ProgrammingLanguage
    let count: Int
    let maxCount: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.codeKeyword.opacity(0.3),
                                    Color.codeKeyword.opacity(0.1)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 32, height: 32)
                    
                    Image(systemName: language.icon)
                        .foregroundColor(.codeKeyword)
                        .font(.system(size: 16))
                }
                
                Text(language.rawValue)
                    .foregroundColor(.white)
                    .fontWeight(.medium)
                Spacer()
                Text("\(count)")
                    .foregroundColor(.codeKeyword)
                    .fontWeight(.semibold)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.codeKeyword.opacity(0.2),
                                    Color.codeKeyword.opacity(0.1)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(height: 10)
                        .shadow(color: Color.black.opacity(0.2), radius: 2, x: 0, y: 1)
                    
                    RoundedRectangle(cornerRadius: 6)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.codeKeyword,
                                    Color.codeString
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(
                            width: geometry.size.width * CGFloat(count) / CGFloat(maxCount),
                            height: 10
                        )
                        .shadow(color: Color.codeKeyword.opacity(0.5), radius: 4, x: 0, y: 2)
                }
            }
            .frame(height: 10)
        }
        .padding()
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.cardGradient)
                
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        LinearGradient(
                            colors: [
                                Color.codeKeyword.opacity(0.2),
                                Color.codeKeyword.opacity(0.05)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            }
        )
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)
    }
}

struct TagCloudView: View {
    let tags: [(tag: String, count: Int)]
    
    var body: some View {
        FlowLayout(spacing: 8) {
            ForEach(tags.prefix(20), id: \.tag) { item in
                Text(item.tag)
                    .font(.system(size: CGFloat(12 + min(item.count, 5)), weight: .medium))
                    .foregroundColor(item.count > 3 ? .codeString : .codeKeyword)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        LinearGradient(
                            colors: [
                                (item.count > 3 ? Color.codeString : Color.codeKeyword).opacity(0.3),
                                (item.count > 3 ? Color.codeString : Color.codeKeyword).opacity(0.15)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .cornerRadius(8)
                    .shadow(
                        color: (item.count > 3 ? Color.codeString : Color.codeKeyword).opacity(0.3),
                        radius: 4,
                        x: 0,
                        y: 2
                    )
            }
        }
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = FlowResult(
            in: proposal.width ?? 0,
            subviews: subviews,
            spacing: spacing
        )
        return result.size
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = FlowResult(
            in: proposal.width ?? 0,
            subviews: subviews,
            spacing: spacing
        )
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.frames[index].minX,
                                     y: bounds.minY + result.frames[index].minY),
                         proposal: .unspecified)
        }
    }
    
    struct FlowResult {
        var size: CGSize = .zero
        var frames: [CGRect] = []
        
        init(in maxWidth: CGFloat, subviews: Subviews, spacing: CGFloat) {
            var currentX: CGFloat = 0
            var currentY: CGFloat = 0
            var lineHeight: CGFloat = 0
            
            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)
                
                if currentX + size.width > maxWidth && currentX > 0 {
                    currentX = 0
                    currentY += lineHeight + spacing
                    lineHeight = 0
                }
                
                frames.append(CGRect(x: currentX, y: currentY, width: size.width, height: size.height))
                lineHeight = max(lineHeight, size.height)
                currentX += size.width + spacing
            }
            
            self.size = CGSize(width: maxWidth, height: currentY + lineHeight)
        }
    }
}

struct RecentlyUsedRow: View {
    let snippet: CodeSnippet
    
    var body: some View {
        HStack {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.codeKeyword.opacity(0.3),
                                Color.codeKeyword.opacity(0.1)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 40, height: 40)
                
                Image(systemName: snippet.language.icon)
                    .foregroundColor(.codeKeyword)
                    .font(.system(size: 20))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(snippet.title)
                    .foregroundColor(.white)
                    .font(.headline)
                    .shadow(color: Color.black.opacity(0.2), radius: 2, x: 0, y: 1)
                
                HStack {
                    Image(systemName: "repeat")
                        .foregroundColor(.codeString)
                        .font(.caption)
                    Text("Used \(snippet.usageCount) times")
                        .foregroundColor(.codeString)
                        .font(.caption)
                        .fontWeight(.medium)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.codeKeyword.opacity(0.5))
                .font(.system(size: 14, weight: .semibold))
        }
        .padding()
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.cardGradient)
                
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.codeKeyword.opacity(0.08),
                                Color.clear
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            }
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(
                    LinearGradient(
                        colors: [
                            Color.codeKeyword.opacity(0.3),
                            Color.codeKeyword.opacity(0.1)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.15), radius: 6, x: 0, y: 3)
        .depthEffect()
    }
}

#Preview {
    CodeStatsView()
}
