//
//  CollectionsView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct CollectionsView: View {
    @StateObject private var viewModel = CollectionViewModel()
    @State private var showingAddCollection = false
    @State private var selectedCollection: Collection?
    @State private var editingCollection: Collection?
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                if viewModel.collections.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "folder")
                            .font(.system(size: 60))
                            .foregroundColor(.codeKeyword.opacity(0.5))
                        Text("No collections yet")
                            .foregroundColor(.white.opacity(0.6))
                        Text("Create collections to organize your snippets")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.4))
                            .multilineTextAlignment(.center)
                    }
                } else {
                    ScrollView {
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 12),
                            GridItem(.flexible(), spacing: 12)
                        ], spacing: 12) {
                            ForEach(viewModel.collections) { collection in
                                CollectionCard(collection: collection, viewModel: viewModel)
                                    .onTapGesture {
                                        selectedCollection = collection
                                    }
                                    .contextMenu {
                                        Button(action: {
                                            editingCollection = collection
                                        }) {
                                            Label("Edit", systemImage: "pencil")
                                        }
                                        
                                        Button(role: .destructive, action: {
                                            viewModel.deleteCollection(collection)
                                        }) {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Collections")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddCollection = true
                    }) {
                        Image(systemName: "plus")
                            .foregroundColor(.codeKeyword)
                    }
                }
            }
            .sheet(isPresented: $showingAddCollection) {
                EditCollectionView(collection: nil)
            }
            .sheet(item: $editingCollection) { collection in
                EditCollectionView(collection: collection)
            }
            .sheet(item: $selectedCollection) { collection in
                CollectionDetailView(collection: collection)
            }
        }
    }
}

struct CollectionCard: View {
    let collection: Collection
    let viewModel: CollectionViewModel
    
    var snippetCount: Int {
        viewModel.snippetsForCollection(collection.id).count
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(hex: collection.color).opacity(0.4),
                                    Color(hex: collection.color).opacity(0.2)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 50, height: 50)
                        .shadow(color: Color(hex: collection.color).opacity(0.4), radius: 8, x: 0, y: 4)
                    
                    Image(systemName: collection.icon)
                        .font(.system(size: 24))
                        .foregroundColor(Color(hex: collection.color))
                }
                
                Spacer()
            }
            
            Text(collection.name)
                .font(.headline)
                .foregroundColor(.white)
                .lineLimit(2)
                .shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 1)
            
            if !collection.description.isEmpty {
                Text(collection.description)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
                    .lineLimit(2)
            }
            
            Spacer()
            
            HStack {
                Image(systemName: "doc.text")
                    .font(.caption)
                    .foregroundColor(.codeKeyword)
                Text("\(snippetCount) snippets")
                    .font(.caption)
                    .foregroundColor(.codeKeyword)
                    .fontWeight(.medium)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                LinearGradient(
                    colors: [
                        Color.codeKeyword.opacity(0.25),
                        Color.codeKeyword.opacity(0.1)
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(6)
            .shadow(color: Color.codeKeyword.opacity(0.2), radius: 2, x: 0, y: 1)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 140)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.cardGradient)
                
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(hex: collection.color).opacity(0.15),
                                Color(hex: collection.color).opacity(0.05)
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
                            Color(hex: collection.color).opacity(0.6),
                            Color(hex: collection.color).opacity(0.3)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 2
                )
        )
        .cornerRadius(16)
        .cardShadow()
        .depthEffect()
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 20, 117, 225) // Default to codeKeyword color
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    CollectionsView()
}
