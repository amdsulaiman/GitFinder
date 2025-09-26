//
//  GitFinderApp.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//
//
//  GitFinderApp.swift
//  GitFinder
//
import SwiftUI

@main
struct GitFinderApp: App {
    @StateObject private var themeManager = ThemeManager.shared
    @StateObject private var networkMonitor = NetworkMonitor.shared

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(themeManager)
                .preferredColorScheme(themeManager.colorScheme)
        }
    }
}
