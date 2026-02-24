//
//  SettingsViewModel.swift
//  92CodeSnap
//
//  Created by Роман Главацкий on 16.02.2026.
//

import Foundation
import SwiftUI
import Combine
import StoreKit
import UIKit


enum FontSize: String, CaseIterable, Codable {
    case small = "Small"
    case medium = "Medium"
    case large = "Large"
    
    var value: CGFloat {
        switch self {
        case .small: return 12
        case .medium: return 14
        case .large: return 16
        }
    }
}

class SettingsViewModel: ObservableObject {
    @AppStorage("fontSize") private var fontSizeString: String = FontSize.medium.rawValue
    @AppStorage("showLineNumbers") var showLineNumbers: Bool = false
    @AppStorage("autoSave") var autoSave: Bool = true
    
    var fontSize: FontSize {
        get {
            FontSize(rawValue: fontSizeString) ?? .medium
        }
        set {
            fontSizeString = newValue.rawValue
            objectWillChange.send()
        }
    }
    
    private let dataManager = DataManager.shared
    
    func clearAllData() {
        dataManager.clearAllData()
    }
    
    func openPrivacyPolicy() {
        if let url = URL(string: "https://www.termsfeed.com/live/7c25d2d5-35ed-4d7b-b636-f6747d37ef21") {
            UIApplication.shared.open(url)
        }
    }
    
    func openTerms() {
        if let url = URL(string: "https://www.termsfeed.com/live/dd511d6d-b27d-4c48-838d-fe73e0225721") {
            UIApplication.shared.open(url)
        }
    }
    
    func rateApp() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
    }
}
