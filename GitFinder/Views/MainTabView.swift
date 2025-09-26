//
//  MainTabView.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//
import SwiftUI

struct MainTabView: View {
    @StateObject private var themeManager = ThemeManager.shared

    init() {
        // Make tab bar opaque
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.systemBackground
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView {
            NavigationStack {
                SearchView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }

            NavigationStack {
                BookmarksView()
            }
            .tabItem {
                Image(systemName: "bookmark.fill")
                Text("Bookmarks")
            }
        }
        .environmentObject(themeManager)
        .preferredColorScheme(themeManager.colorScheme)
    }
}

