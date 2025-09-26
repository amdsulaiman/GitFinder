# 📱 GitFinder

GitFinder is an iOS app built with **SwiftUI + MVVM** that lets you:

- 🔍 Search GitHub users by username
- 👤 View user profiles (avatar, bio, followers, repo count)
- 📂 Explore their public repositories with pagination
- ⭐ Bookmark users for offline access

---

## ✨ Features

### 🔍 User Search
- Search GitHub users by typing their username
- Shows list of matching users with avatars

### 👤 User Profile
- Displays avatar, bio, followers, and repository count
- Opens repository list view on tap

### 📂 Repository List
- Paginated repository list
- Shows stars ⭐ and forks 🍴 count
- Handles empty repo state gracefully

### 📑 Bookmarks
- Save users locally
- Works completely **offline** (no internet required)

### 🌐 Network Handling
- Online flow: Search → Profile → Repositories → Needs API
- Offline flow: Bookmarks → Profile → Repositories → Works from local cache
- Shows inline alerts if no intent is provided

---

## 🏛️ Architecture

- **MVVM**: Separation of concerns using `View`, `ViewModel`, and `Model`
- **Environment Objects**:
  - `ThemeManager` → Dark/Light mode support
  - `NetworkMonitor` → Internet connectivity tracking
- **Reusable Components**:
  - `NoNetworkView` → Displays when internet is unavailable
  - `AlertPlaceholderView` → Inline alerts for missing intent or empty state

---

## 🛠️ Tech Stack

- **SwiftUI** → UI Layer
- **Combine** → Reactive updates
- **URLSession** → GitHub API calls
- **Core Data** → Offline bookmarks
- **Swift Package Manager** → Dependencies

---


## 🚀 Getting Started

### Prerequisites
- Xcode 15+
- iOS 16+
- Swift 5.9+

### Installation
1. Clone the repo:
   ```bash
   git clone https://github.com/your-username/GitFinder.git
Open GitFinder.xcodeproj in Xcode

Build & run on Simulator or Device

