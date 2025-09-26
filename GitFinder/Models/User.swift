
//  User.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 26/09/25.
import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let login: String
    let avatarUrl: String
    let bio: String?
    let followers: Int
    let publicRepos: Int?
    
    enum CodingKeys: String, CodingKey {
        case id, login, bio, followers
        case avatarUrl = "avatar_url"
        case publicRepos = "public_repos"
    }
}
