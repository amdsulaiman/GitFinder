
//
//  SearchView.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//
import SwiftUI
import SDWebImageSwiftUI

struct SearchView: View {
    @StateObject private var viewModel = UserViewModel()
    @State private var navigateToSettings = false

    var body: some View {
        VStack(spacing: 0) {
            CustomHeader(title: "GitFinder") {
                navigateToSettings = true
            }

            // MARK: - Search & Results
            ScrollView {
                VStack(spacing: 22) {
                    searchBar
                    searchResults
                }
                .padding(.vertical)
            }
        }
        .background(
            NavigationLink(destination: SettingsView(), isActive: $navigateToSettings) {
                EmptyView()
            }
        )
    }
}

// MARK: - Search Bar
private extension SearchView {
    var searchBar: some View {
        TextField("Search GitHub users", text: $viewModel.searchText)
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(8)
            .padding(.horizontal)
            .padding(.top, 8)
    }
}

// MARK: - Search Results
private extension SearchView {
    var searchResults: some View {
        LazyVStack(spacing: 12) {
            
            if viewModel.isLoading && viewModel.page == 1 {
                ProgressView().scaleEffect(1.2).padding()
            }

            else if !NetworkMonitor.shared.isConnected && !viewModel.searchText.isEmpty {
                ErrorStateView(message: "No internet connection", systemImage: "wifi.slash").padding()
            }

            else if let error = viewModel.errorMessage, viewModel.users.isEmpty {
                ErrorStateView(message: error, systemImage: "exclamationmark.triangle.fill").padding()
            }

            else if !viewModel.isLoading && viewModel.users.isEmpty && !viewModel.searchText.isEmpty {
                ErrorStateView(message: "User not found", systemImage: "person.crop.circle.badge.xmark").padding()
            }

            else if viewModel.searchText.isEmpty {
                ErrorStateView(message: "Start by searching a GitHub user", systemImage: "magnifyingglass").padding()
            }

            ForEach(viewModel.users) { user in
                NavigationLink(destination: UserProfileView(username: user.login)) {
                    userCard(for: user)
                }
                .onAppear {
                    viewModel.loadMoreIfNeeded(currentUser: user)
                }

                if viewModel.isLoadingMore && viewModel.users.last?.id == user.id {
                    HStack { Spacer(); ProgressView().padding(); Spacer() }
                }
            }

            Spacer(minLength: 16)
        }
        .padding(.vertical)
    }

    func userCard(for user: UserSummary) -> some View {
        HStack(spacing: 12) {
            WebImage(url: URL(string: user.avatarUrl))
                .resizable()
                .indicator(.activity)
                .frame(width: 50, height: 50)
                .clipShape(Circle())

            Text(user.login)
                .font(.headline)
                .foregroundColor(.primary)
                .lineLimit(1)
                .truncationMode(.tail)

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
}
