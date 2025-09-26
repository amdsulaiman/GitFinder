
//
//  UserService.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//
import Foundation
import Combine

class UserService {
    private let baseURL = "https://api.github.com"
    
    func searchUsers(query: String, page: Int = 1, perPage: Int = 20) -> AnyPublisher<[UserSummary], NetworkError> {
        guard let url = URL(string: "\(baseURL)/search/users?q=\(query)&page=\(page)&per_page=\(perPage)") else {
            return Fail(error: NetworkError.invalidURL).eraseToAnyPublisher()
        }
        
        return NetworkManager.shared.request<SearchResponse>(url)
            .map { (response: SearchResponse) in
                response.items
            }
            .eraseToAnyPublisher()
    }


    
    func fetchUser(username: String) -> AnyPublisher<User, NetworkError> {
        guard let url = URL(string: "\(baseURL)/users/\(username)") else {
            return Fail(error: NetworkError.invalidURL).eraseToAnyPublisher()
        }
        return NetworkManager.shared.request(url)
    }
    
    func fetchRepositories(username: String, page: Int = 1, perPage: Int = 20) -> AnyPublisher<[Repository], NetworkError> {
        guard let url = URL(string: "\(baseURL)/users/\(username)/repos?page=\(page)&per_page=\(perPage)") else {
            return Fail(error: NetworkError.invalidURL).eraseToAnyPublisher()
        }
        return NetworkManager.shared.request(url)
    }
}

