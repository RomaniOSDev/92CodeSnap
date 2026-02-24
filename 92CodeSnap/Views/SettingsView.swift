//
//  SettingsView.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @State private var showingClearAlert = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundGradient.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Header
                        Text("Settings")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.codeKeyword)
                            .shadow(color: Color.codeKeyword.opacity(0.5), radius: 8, x: 0, y: 4)
                            .padding(.horizontal)
                            .padding(.top)
                        
                        // Editor Settings
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Editor")
                                .font(.headline)
                                .foregroundColor(.codeKeyword)
                                .padding(.horizontal)
                            
                                VStack(spacing: 0) {
                                // Font Size
                                HStack {
                                    Text("Font Size")
                                        .foregroundColor(.white)
                                        .fontWeight(.medium)
                                    Spacer()
                                    Picker("Font Size", selection: $viewModel.fontSize) {
                                        ForEach(FontSize.allCases, id: \.self) { size in
                                            Text(size.rawValue).tag(size)
                                        }
                                    }
                                    .pickerStyle(.menu)
                                    .tint(.codeKeyword)
                                }
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color.white.opacity(0.08),
                                            Color.white.opacity(0.03)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                
                                Divider()
                                    .background(
                                        LinearGradient(
                                            colors: [
                                                Color.codeKeyword.opacity(0.4),
                                                Color.codeKeyword.opacity(0.1)
                                            ],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                
                                // Show Line Numbers
                                Toggle(isOn: $viewModel.showLineNumbers) {
                                    Text("Show Line Numbers")
                                        .foregroundColor(.white)
                                        .fontWeight(.medium)
                                }
                                .tint(.codeKeyword)
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color.white.opacity(0.08),
                                            Color.white.opacity(0.03)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                
                                Divider()
                                    .background(
                                        LinearGradient(
                                            colors: [
                                                Color.codeKeyword.opacity(0.4),
                                                Color.codeKeyword.opacity(0.1)
                                            ],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                
                                // Auto Save
                                Toggle(isOn: $viewModel.autoSave) {
                                    Text("Auto Save")
                                        .foregroundColor(.white)
                                        .fontWeight(.medium)
                                }
                                .tint(.codeKeyword)
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color.white.opacity(0.08),
                                            Color.white.opacity(0.03)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                            }
                            .background(
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.cardGradient)
                                    
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color.codeKeyword.opacity(0.08),
                                                    Color.clear
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                }
                            )
                            .cornerRadius(16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(
                                        LinearGradient(
                                            colors: [
                                                Color.codeKeyword.opacity(0.4),
                                                Color.codeKeyword.opacity(0.1)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 1.5
                                    )
                            )
                            .cardShadow()
                            .depthEffect()
                            .padding(.horizontal)
                        }
                        
                        // Data Management
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Data")
                                .font(.headline)
                                .foregroundColor(.codeKeyword)
                                .padding(.horizontal)
                            
                            Button(action: {
                                showingClearAlert = true
                            }) {
                                HStack {
                                    ZStack {
                                        Circle()
                                            .fill(
                                                LinearGradient(
                                                    colors: [
                                                        Color.codeString.opacity(0.3),
                                                        Color.codeString.opacity(0.1)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                            .frame(width: 32, height: 32)
                                        
                                        Image(systemName: "trash")
                                            .foregroundColor(.codeString)
                                            .font(.system(size: 16))
                                    }
                                    
                                    Text("Clear All Data")
                                        .foregroundColor(.codeString)
                                        .fontWeight(.semibold)
                                    Spacer()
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
                                                        Color.codeString.opacity(0.12),
                                                        Color.codeString.opacity(0.04)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                    }
                                )
                                .cornerRadius(14)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(
                                            LinearGradient(
                                                colors: [
                                                    Color.codeString.opacity(0.5),
                                                    Color.codeString.opacity(0.2)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            ),
                                            lineWidth: 1.5
                                        )
                                )
                                .shadow(color: Color.codeString.opacity(0.2), radius: 6, x: 0, y: 3)
                            }
                            .padding(.horizontal)
                        }
                        
                        // Legal & Support
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Legal & Support")
                                .font(.headline)
                                .foregroundColor(.codeKeyword)
                                .padding(.horizontal)
                            
                            VStack(spacing: 0) {
                                // Rate Us
                                Button(action: {
                                    viewModel.rateApp()
                                }) {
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
                                            
                                            Image(systemName: "star.fill")
                                                .foregroundColor(.codeKeyword)
                                                .font(.system(size: 16))
                                        }
                                        
                                        Text("Rate Us")
                                            .foregroundColor(.white)
                                            .fontWeight(.medium)
                                        
                                        Spacer()
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.white.opacity(0.5))
                                            .font(.system(size: 14, weight: .semibold))
                                    }
                                    .padding()
                                    .background(
                                        LinearGradient(
                                            colors: [
                                                Color.white.opacity(0.08),
                                                Color.white.opacity(0.03)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                }
                                
                                Divider()
                                    .background(
                                        LinearGradient(
                                            colors: [
                                                Color.codeKeyword.opacity(0.4),
                                                Color.codeKeyword.opacity(0.1)
                                            ],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                
                                // Privacy Policy
                                Button(action: {
                                    viewModel.openPrivacyPolicy()
                                }) {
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
                                            
                                            Image(systemName: "lock.shield.fill")
                                                .foregroundColor(.codeKeyword)
                                                .font(.system(size: 16))
                                        }
                                        
                                        Text("Privacy Policy")
                                            .foregroundColor(.white)
                                            .fontWeight(.medium)
                                        
                                        Spacer()
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.white.opacity(0.5))
                                            .font(.system(size: 14, weight: .semibold))
                                    }
                                    .padding()
                                    .background(
                                        LinearGradient(
                                            colors: [
                                                Color.white.opacity(0.08),
                                                Color.white.opacity(0.03)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                }
                                
                                Divider()
                                    .background(
                                        LinearGradient(
                                            colors: [
                                                Color.codeKeyword.opacity(0.4),
                                                Color.codeKeyword.opacity(0.1)
                                            ],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                
                                // Terms of Service
                                Button(action: {
                                    viewModel.openTerms()
                                }) {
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
                                            
                                            Image(systemName: "doc.text.fill")
                                                .foregroundColor(.codeKeyword)
                                                .font(.system(size: 16))
                                        }
                                        
                                        Text("Terms of Service")
                                            .foregroundColor(.white)
                                            .fontWeight(.medium)
                                        
                                        Spacer()
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.white.opacity(0.5))
                                            .font(.system(size: 14, weight: .semibold))
                                    }
                                    .padding()
                                    .background(
                                        LinearGradient(
                                            colors: [
                                                Color.white.opacity(0.08),
                                                Color.white.opacity(0.03)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                }
                            }
                            .background(
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.cardGradient)
                                    
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color.codeKeyword.opacity(0.08),
                                                    Color.clear
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                }
                            )
                            .cornerRadius(16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(
                                        LinearGradient(
                                            colors: [
                                                Color.codeKeyword.opacity(0.4),
                                                Color.codeKeyword.opacity(0.1)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 1.5
                                    )
                            )
                            .cardShadow()
                            .depthEffect()
                            .padding(.horizontal)
                        }
                        
                        // App Info
                        VStack(alignment: .leading, spacing: 8) {
                            Text("CodeSnap")
                                .font(.headline)
                                .foregroundColor(.codeKeyword)
                            
                            Text("Version 1.0.0")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.6))
                            
                            Text("A code snippet manager for developers")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.6))
                        }
                        .padding(.horizontal)
                        .padding(.top, 16)
                    }
                    .padding(.bottom, 32)
                }
            }
            .navigationBarHidden(true)
            .alert("Clear All Data", isPresented: $showingClearAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Clear", role: .destructive) {
                    viewModel.clearAllData()
                }
            } message: {
                Text("This will permanently delete all your snippets. This action cannot be undone.")
            }
        }
    }
}

#Preview {
    SettingsView()
}
