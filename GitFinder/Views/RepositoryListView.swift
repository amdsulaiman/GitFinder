
//
//  RepositoryListView.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import SwiftUI
import SDWebImageSwiftUI

struct RepositoryListView: View {
    let username: String
    @StateObject private var viewModel = RepositoryViewModel()

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                content
                Spacer(minLength: 16)
            }
            .padding(.vertical)
        }
        .refreshable {
            viewModel.refresh()
        }
        .onAppear {
            viewModel.username = username
            fetchRepositoriesIfConnected()
        }
        .onReceive(NetworkMonitor.shared.$isConnected) { isConnected in
            if isConnected, viewModel.repositories.isEmpty {
                fetchRepositoriesIfConnected()
            }
        }
        .navigationTitle("Repositories")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading && viewModel.repositories.isEmpty {
            ProgressView()
                .scaleEffect(1.5)
                .padding()
        } else if !NetworkMonitor.shared.isConnected {
            ErrorStateView(message: "No internet connection", systemImage: "wifi.slash")
                .padding()
        } else if let error = viewModel.errorMessage, viewModel.repositories.isEmpty {
            ErrorStateView(message: error, systemImage: "exclamationmark.triangle.fill")
                .padding()
        } else if viewModel.repositories.isEmpty {
            ErrorStateView(message: "No repositories found", systemImage: "folder.badge.questionmark")
                .padding()
        } else {
            repositoryCards
        }
    }

    @ViewBuilder
    private var repositoryCards: some View {
        ForEach(viewModel.repositories) { repo in
            RepositoryListItem(
                repo: repo,
                isLoadingMore: viewModel.isLoadingMore && viewModel.repositories.last?.id == repo.id
            )
            .onAppear {
                viewModel.loadMoreIfNeeded(currentRepo: repo)
            }
        }
    }

    private func fetchRepositoriesIfConnected() {
        guard NetworkMonitor.shared.isConnected else { return }
        viewModel.fetchRepositories()
    }
}
import SwiftUI

struct RepositoryListItem: View {
    let repo: Repository
    let isLoadingMore: Bool

    var body: some View {
        VStack(spacing: 0) {
            repoCard(for: repo)
            if isLoadingMore {
                ProgressView()
                    .padding(.vertical)
            }
        }
    }

    private func repoCard(for repo: Repository) -> some View {
        HStack(spacing: 12) {
            repoInfo(for: repo)
            Spacer()
            repoStats(for: repo)
        }
        .padding()
        .frame(height: 80)
        .background(cardBackground)
        .padding(.horizontal)
    }

    private func repoInfo(for repo: Repository) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(repo.name)
                .font(.headline)
                .foregroundColor(.primary)
                .lineLimit(1)
                .truncationMode(.tail)
            if let description = repo.description {
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                    .truncationMode(.tail)
                    .frame(maxHeight: 40, alignment: .top)
            }
        }
    }

    private func repoStats(for repo: Repository) -> some View {
        HStack(spacing: 16) {
            Label("\(repo.stargazersCount)", systemImage: "star.fill")
                .foregroundColor(.yellow)
                .font(.caption)
            Label("\(repo.forksCount)", systemImage: "tuningfork")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(width: 90, alignment: .trailing)
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color(.systemBackground))
            .shadow(color: Color.primary.opacity(0.2), radius: 6, x: 0, y: 4)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 0.8)
            )
    }
}
