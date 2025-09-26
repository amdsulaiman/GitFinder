
//  Repository.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 26/09/25.
//
import Foundation

struct Repository: Codable, Identifiable {
    let id: Int
    let name: String
    let description: String?
    let stargazersCount: Int
    let forksCount: Int
    
    enum CodingKeys: String, CodingKey {
        case id, name, description
        case stargazersCount = "stargazers_count"
        case forksCount = "forks_count"
    }
}
