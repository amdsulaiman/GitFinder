//
//  UserViewModel.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import SwiftUI
import SDWebImageSwiftUI

struct UserProfileView: View {
    let username: String
    @StateObject private var viewModel = UserProfileViewModel()
    @ObservedObject private var bookmarkManager = BookmarkManager.shared

    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView()
                    .scaleEffect(1.5)
                    .padding()
            }
            else if let error = viewModel.errorMessage {
                ErrorStateView(
                    message: error,
                    systemImage: "exclamationmark.triangle.fill"
                )
            }
            else if let user = viewModel.user {
                ScrollView {
                    VStack(spacing: 16) {
                        WebImage(url: URL(string: user.avatarUrl))
                            .resizable()
                            .indicator(.activity)
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())

                        Text(user.login)
                            .font(.title2)
                            .bold()

                        if let bio = user.bio {
                            Text(bio)
                                .font(.body)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                        }

                        HStack(spacing: 40) {
                            VStack {
                                Text("Followers")
                                    .font(.subheadline)
                                Text("\(user.followers)")
                                    .bold()
                            }

                            VStack {
                                Text("Repositories")
                                    .font(.subheadline)
                                Text("\(user.publicRepos ?? 0)")
                                    .bold()
                            }
                        }

                        NavigationLink(
                            destination: RepositoryListView(username: user.login)
                        ) {
                            Text("View Repositories")
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                    }
                    .padding()
                }
            }
            else {
                ErrorStateView(
                    message: "User not found",
                    systemImage: "person.crop.circle.badge.xmark"
                )
            }
        }
        .onAppear {
            viewModel.fetchUser(
                username: username,
                allowOffline: true,
                onNoInternet: {
                }
            )
        }
        .navigationTitle(username)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                if let user = viewModel.user {
                    Button(action: {
                        bookmarkManager.toggleBookmark(user: user)
                    }) {
                        Image(systemName: bookmarkManager.isBookmarked(userID: Int64(user.id)) ? "bookmark.fill" : "bookmark")
                            .font(.title2)
                            .foregroundColor(bookmarkManager.isBookmarked(userID: Int64(user.id)) ? .blue : .gray)
                    }
                }
            }
        }
    }
}

