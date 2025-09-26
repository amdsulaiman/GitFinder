
//  NetworkManager.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 26/09/25.
import Foundation
import Combine

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case decodingError
    case serverError(String)
    case noInternet
    case userNotFound
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."
        case .decodingError:
            return "Failed to decode response."
        case .serverError(let message):
            return message
        case .noInternet:
            return "No internet connection."
        case .userNotFound:
            return "User not found."
        case .unknown:
            return "Unknown error occurred."
        }
    }
}

class NetworkManager {
    static let shared = NetworkManager()
    private let session: URLSession
    
    private init() {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 15
        self.session = URLSession(configuration: config)
    }
    
    func request<T: Decodable>(_ url: URL) -> AnyPublisher<T, NetworkError> {
        session.dataTaskPublisher(for: url)
            .tryMap { result in
                guard let httpResponse = result.response as? HTTPURLResponse else {
                    throw NetworkError.unknown
                }
                if httpResponse.statusCode == 404 {
                    throw NetworkError.userNotFound
                }
                if !(200...299).contains(httpResponse.statusCode) {
                    throw NetworkError.serverError("Server error: \(httpResponse.statusCode)")
                }
                return result.data
            }
            .decode(type: T.self, decoder: JSONDecoder())
            .mapError { error in
                if let networkError = error as? NetworkError {
                    return networkError
                }
                if error is DecodingError {
                    return .decodingError
                }
                return .unknown
            }
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}
