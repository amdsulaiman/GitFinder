//
//  ThemeManager.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import SwiftUI
import Combine

enum AppTheme: String {
    case light, dark
}

final class ThemeManager: ObservableObject {
    static let shared = ThemeManager()
    
    @Published var currentTheme: AppTheme {
        didSet {
            UserDefaults.standard.set(currentTheme.rawValue, forKey: "app_theme")
            colorScheme = currentTheme == .dark ? .dark : .light
        }
    }
    
    @Published var colorScheme: ColorScheme? = .light
    
    private init() {
        if let saved = UserDefaults.standard.string(forKey: "app_theme"),
           let theme = AppTheme(rawValue: saved) {
            self.currentTheme = theme
        } else {
            self.currentTheme = .light
        }
        self.colorScheme = currentTheme == .dark ? .dark : .light
    }
    
    func toggleTheme() {
        currentTheme = currentTheme == .dark ? .light : .dark
    }
}
