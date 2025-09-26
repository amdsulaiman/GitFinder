//
//  UserViewModel.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//
import Foundation
import Combine

class UserViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var users: [UserSummary] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var page = 1
    @Published var hasMore = true
    @Published var isLoadingMore = false
    
    @Published var showNoInternetAlert = false
    
    private let userService = UserService()
    private var cancellables = Set<AnyCancellable>()
    private var debounceCancellable: AnyCancellable?
    private let perPage = 20
    
    init() {
        debounceCancellable = $searchText
            .removeDuplicates()
            .debounce(for: .milliseconds(500), scheduler: DispatchQueue.main)
            .sink { [weak self] text in
                guard let self = self else { return }
                
                self.page = 1
                self.hasMore = true
                self.users = []
                self.errorMessage = nil
                
                if text.count >= 3 {
                    self.searchUsers()
                } else if !text.isEmpty {
                    self.errorMessage = "Enter at least 3 characters"
                }
            }
    }
    
    func searchUsers() {
        guard searchText.count >= 3 else { return }
        
        if !NetworkMonitor.shared.isConnected {
            showNoInternetAlert = true
            return
        }
        
        isLoading = page == 1
        isLoadingMore = page > 1
        errorMessage = nil
        
        userService.searchUsers(query: searchText, page: page, perPage: perPage)
            .sink(receiveCompletion: { [weak self] completion in
                self?.isLoading = false
                self?.isLoadingMore = false
                switch completion {
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    self?.hasMore = false
                case .finished: break
                }
            }, receiveValue: { [weak self] newUsers in
                guard let self = self else { return }
                
                if self.page == 1 {
                    self.users = newUsers
                } else {
                    self.users.append(contentsOf: newUsers)
                }
                
                if self.page == 1 && self.users.isEmpty {
                    self.errorMessage = "User not found"
                }
                
                self.hasMore = newUsers.count == self.perPage
            })
            .store(in: &cancellables)
    }
    
    func loadMoreIfNeeded(currentUser: UserSummary) {
        guard hasMore, !isLoading, !isLoadingMore,
              let last = users.last, last.id == currentUser.id else { return }
        
        page += 1
        searchUsers()
    }
}
