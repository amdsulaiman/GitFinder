//
//  BookmarkManager.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 26/09/25.
//

import CoreData
import SwiftUI

class BookmarkManager: ObservableObject {
    static let shared = BookmarkManager()
    private let container: NSPersistentContainer
    
    @Published var bookmarkedUsers: [BookmarkedUser] = []
    
    private init() {
        container = NSPersistentContainer(name: "GitFinder")
        container.loadPersistentStores { _, error in
            if let error = error {
                print("Core Data failed: \(error)")
            }
        }
        fetchBookmarks()
    }
    
    func fetchBookmarks() {
        let request: NSFetchRequest<BookmarkedUser> = BookmarkedUser.fetchRequest()
        do {
            bookmarkedUsers = try container.viewContext.fetch(request)
        } catch {
            print("Fetch error: \(error)")
        }
    }
    
    func isBookmarked(userID: Int64) -> Bool {
        bookmarkedUsers.contains(where: { $0.id == userID })
    }
    
    func toggleBookmark(user: User) {
        if let existing = bookmarkedUsers.first(where: { $0.id == Int64(user.id) }) {
            container.viewContext.delete(existing)
        } else {
            let newBookmark = BookmarkedUser(context: container.viewContext)
            newBookmark.id = Int64(user.id)
            newBookmark.login = user.login
            newBookmark.avatarUrl = user.avatarUrl
            newBookmark.bio = user.bio ?? ""
            newBookmark.followers = Int64(user.followers)
            newBookmark.publicRepos = Int64(user.publicRepos ?? 0)
        }
        
        do {
            try container.viewContext.save()
            fetchBookmarks()
        } catch {
            print("Save error: \(error)")
        }
    }
    
    func getUserFromCache(username: String) -> User? {
            if let bookmarked = bookmarkedUsers.first(where: { $0.login == username }) {
                return User(
                    id: Int(bookmarked.id),
                    login: bookmarked.login ?? "",
                    avatarUrl: bookmarked.avatarUrl ?? "",
                    bio: bookmarked.bio,
                    followers: Int(bookmarked.followers),
                    publicRepos: Int(bookmarked.publicRepos ?? 0)
                )
            }
            return nil
        }
}
