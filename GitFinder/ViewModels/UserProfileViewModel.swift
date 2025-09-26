//
//  UserProfileViewModel.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import Foundation
import Combine

class UserProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let userService = UserService()
    private var cancellables = Set<AnyCancellable>()

    func fetchUser(username: String, allowOffline: Bool = false, onNoInternet: (() -> Void)? = nil) {
        let isConnected = NetworkMonitor.shared.isConnected
        
        if !isConnected && !allowOffline {
            onNoInternet?()
            return
        }

        if allowOffline, let cachedUser = BookmarkManager.shared.getUserFromCache(username: username) {
            self.user = cachedUser
            return
        }
        
        if !isConnected && allowOffline {
            self.errorMessage = "User not available offline"
            return
        }

        isLoading = true
        errorMessage = nil

        userService.fetchUser(username: username)
            .sink { [weak self] completion in
                guard let self = self else { return }
                self.isLoading = false
                switch completion {
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                case .finished:
                    break
                }
            } receiveValue: { [weak self] user in
                self?.user = user
            }
            .store(in: &cancellables)
    }
}
