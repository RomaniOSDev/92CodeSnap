//
//  EditCollectionView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct EditCollectionView: View {
    @StateObject private var viewModel = CollectionViewModel()
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var description: String = ""
    @State private var selectedColor: String = "#1475E1"
    @State private var selectedIcon: String = "folder.fill"
    
    let collection: Collection?
    
    let colors = ["#1475E1", "#16FF16", "#FF6B6B", "#FFD93D", "#6BCF7F", "#4ECDC4", "#95E1D3", "#F38181"]
    let icons = ["folder.fill", "star.fill", "heart.fill", "bookmark.fill", "tag.fill", "square.stack.3d.up.fill", "cube.fill", "sparkles"]
    
    init(collection: Collection? = nil) {
        self.collection = collection
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Name
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Name")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            TextField("Collection name", text: $name)
                                .foregroundColor(.white)
                                .accentColor(.codeKeyword)
                                .padding(12)
                                .background(
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(
                                                LinearGradient(
                                                    colors: [
                                                        Color.white.opacity(0.15),
                                                        Color.white.opacity(0.05)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                        
                                        RoundedRectangle(cornerRadius: 12)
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
                                    }
                                )
                                .cornerRadius(12)
                                .textFieldStyle(.plain)
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                        }
                        .padding(.horizontal)
                        .padding(.top)
                        
                        // Description
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Description")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            TextField("Optional description", text: $description, axis: .vertical)
                                .foregroundColor(.white)
                                .accentColor(.codeKeyword)
                                .lineLimit(3...6)
                                .padding(12)
                                .background(
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(
                                                LinearGradient(
                                                    colors: [
                                                        Color.white.opacity(0.15),
                                                        Color.white.opacity(0.05)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                        
                                        RoundedRectangle(cornerRadius: 12)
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
                                    }
                                )
                                .cornerRadius(12)
                                .textFieldStyle(.plain)
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                        }
                        .padding(.horizontal)
                        
                        // Color
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Color")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(colors, id: \.self) { color in
                                        ZStack {
                                            Circle()
                                                .fill(
                                                    LinearGradient(
                                                        colors: [
                                                            Color(hex: color),
                                                            Color(hex: color).opacity(0.8)
                                                        ],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    )
                                                )
                                                .frame(width: 44, height: 44)
                                                .shadow(
                                                    color: selectedColor == color ? Color(hex: color).opacity(0.5) : Color.clear,
                                                    radius: 8,
                                                    x: 0,
                                                    y: 4
                                                )
                                            
                                            if selectedColor == color {
                                                Circle()
                                                    .stroke(Color.white, lineWidth: 3)
                                                    .frame(width: 44, height: 44)
                                            } else {
                                                Circle()
                                                    .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                                    .frame(width: 44, height: 44)
                                            }
                                        }
                                        .onTapGesture {
                                            selectedColor = color
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.horizontal)
                        
                        // Icon
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Icon")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(icons, id: \.self) { icon in
                                        ZStack {
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(
                                                    selectedIcon == icon
                                                        ? LinearGradient(
                                                            colors: [
                                                                Color(hex: selectedColor).opacity(0.3),
                                                                Color(hex: selectedColor).opacity(0.15)
                                                            ],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        )
                                                        : LinearGradient(
                                                            colors: [
                                                                Color.white.opacity(0.15),
                                                                Color.white.opacity(0.05)
                                                            ],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        )
                                                )
                                                .frame(width: 44, height: 44)
                                                .shadow(
                                                    color: selectedIcon == icon ? Color(hex: selectedColor).opacity(0.4) : Color.clear,
                                                    radius: 6,
                                                    x: 0,
                                                    y: 3
                                                )
                                            
                                            Image(systemName: icon)
                                                .font(.system(size: 20))
                                                .foregroundColor(selectedIcon == icon ? Color(hex: selectedColor) : .white.opacity(0.6))
                                        }
                                        .onTapGesture {
                                            selectedIcon = icon
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.horizontal)
                        
                        // Preview
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Preview")
                                .foregroundColor(.codeKeyword)
                                .font(.headline)
                            
                            HStack {
                                ZStack {
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color(hex: selectedColor).opacity(0.4),
                                                    Color(hex: selectedColor).opacity(0.2)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 50, height: 50)
                                        .shadow(color: Color(hex: selectedColor).opacity(0.4), radius: 8, x: 0, y: 4)
                                    
                                    Image(systemName: selectedIcon)
                                        .font(.system(size: 24))
                                        .foregroundColor(Color(hex: selectedColor))
                                }
                                
                                VStack(alignment: .leading) {
                                    Text(name.isEmpty ? "Collection name" : name)
                                        .font(.headline)
                                        .foregroundColor(.white)
                                        .shadow(color: Color.black.opacity(0.2), radius: 2, x: 0, y: 1)
                                    Text(description.isEmpty ? "Description" : description)
                                        .font(.caption)
                                        .foregroundColor(.white.opacity(0.6))
                                }
                                
                                Spacer()
                            }
                            .padding()
                            .background(
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.cardGradient)
                                    
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color(hex: selectedColor).opacity(0.15),
                                                    Color(hex: selectedColor).opacity(0.05)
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
                                                Color(hex: selectedColor).opacity(0.6),
                                                Color(hex: selectedColor).opacity(0.3)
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
                        .padding(.horizontal)
                        .padding(.bottom, 32)
                    }
                }
            }
            .navigationTitle(collection == nil ? "New Collection" : "Edit Collection")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.codeString)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveCollection()
                    }
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        LinearGradient(
                            colors: name.isEmpty
                                ? [Color.gray.opacity(0.6), Color.gray.opacity(0.3)]
                                : [Color.codeKeyword, Color.codeKeyword.opacity(0.8)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .cornerRadius(10)
                    .buttonShadow()
                    .disabled(name.isEmpty)
                }
            }
            .onAppear {
                if let collection = collection {
                    name = collection.name
                    description = collection.description
                    selectedColor = collection.color
                    selectedIcon = collection.icon
                }
            }
        }
    }
    
    private func saveCollection() {
        if let existing = collection {
            var updated = existing
            updated.name = name
            updated.description = description
            updated.color = selectedColor
            updated.icon = selectedIcon
            viewModel.updateCollection(updated)
        } else {
            let newCollection = Collection(
                name: name,
                description: description,
                color: selectedColor,
                icon: selectedIcon
            )
            viewModel.addCollection(newCollection)
        }
        dismiss()
    }
}

#Preview {
    EditCollectionView()
}
