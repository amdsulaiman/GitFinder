
//
//  BookmarksView.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import SwiftUI
import SDWebImageSwiftUI

struct BookmarksView: View {
    @ObservedObject var bookmarkManager = BookmarkManager.shared
    @State private var navigateToSettings = false
    
    var body: some View {
        VStack(spacing: 0) {
            
            CustomHeader(title: "Bookmarks") {
                navigateToSettings = true
            }
            
            ScrollView {
                VStack(spacing: 20) {
                    
                    if bookmarkManager.bookmarkedUsers.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "bookmark.slash")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .foregroundColor(.secondary.opacity(0.7))
                            
                            Text("No bookmarked users")
                                .font(.title3)
                                .foregroundColor(.secondary)
                        }
                        .padding(.top, 0)
                    }
                    
                    ForEach(bookmarkManager.bookmarkedUsers, id: \.id) { user in
                        NavigationLink(destination: UserProfileView(username: user.login ?? "")) {
                            HStack(spacing: 12) {
                                WebImage(url: URL(string: user.avatarUrl ?? ""))
                                    .resizable()
                                    .indicator(.activity)
                                    .frame(width: 50, height: 50)
                                    .clipShape(Circle())
                                
                                Text(user.login ?? "")
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                    .lineLimit(1)
                                
                                Spacer()
                            }
                            .padding()
                            .frame(height: 80)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(.systemBackground))
                                    .shadow(color: Color.primary.opacity(0.2), radius: 6, x: 0, y: 4)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.gray.opacity(0.3), lineWidth: 0.8)
                                    )
                            )
                            .padding(.horizontal)
                        }
                        .buttonStyle(.plain)
                    }
                    
                    Spacer(minLength: 0)
                }
                .padding(.top)
            }
        }
        .background(
            NavigationLink(destination: SettingsView(), isActive: $navigateToSettings) {
                EmptyView()
            }
        )
    }
}
