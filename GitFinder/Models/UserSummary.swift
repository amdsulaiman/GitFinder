//
//  UserSummary.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

struct UserSummary: Codable, Identifiable {
    let id: Int
    let login: String
    let avatarUrl: String

    enum CodingKeys: String, CodingKey {
        case id, login
        case avatarUrl = "avatar_url"
    }
}

struct SearchResponse: Codable {
    let items: [UserSummary]
}
