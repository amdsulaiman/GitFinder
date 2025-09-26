
//
//  RepositoryViewModel.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//
import Foundation
import Combine

class RepositoryViewModel: ObservableObject {
    @Published var repositories: [Repository] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var page = 1
    @Published var hasMore = true
    @Published var isRefreshing = false
    @Published var showNoInternetAlert = false

    private let userService = UserService()
    private var cancellables = Set<AnyCancellable>()
    private let perPage = 20
    var username: String = ""

    var isLoadingMore: Bool {
        return isLoading && !repositories.isEmpty
    }

    func fetchRepositories(reset: Bool = false) {
        guard !username.isEmpty else { return }

        if !NetworkMonitor.shared.isConnected {
            showNoInternetAlert = true
            return
        }

        if reset {
            page = 1
            hasMore = true
            repositories = []
        }

        isLoading = true
        errorMessage = nil

        userService.fetchRepositories(username: username, page: page, perPage: perPage)
            .sink(receiveCompletion: { [weak self] completion in
                self?.isLoading = false
                self?.isRefreshing = false
                switch completion {
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    self?.hasMore = false
                case .finished: break
                }
            }, receiveValue: { [weak self] newRepos in
                guard let self = self else { return }

                if self.page == 1 {
                    self.repositories = newRepos
                } else {
                    self.repositories.append(contentsOf: newRepos)
                }

                self.hasMore = newRepos.count == self.perPage
            })
            .store(in: &cancellables)
    }

    func loadMoreIfNeeded(currentRepo: Repository) {
        guard hasMore, !isLoading, let last = repositories.last, last.id == currentRepo.id else { return }
        page += 1
        fetchRepositories()
    }

    func refresh() {
        isRefreshing = true
        fetchRepositories(reset: true)
    }
}
