//
//  ContentView.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import SwiftUI


struct ContentView: View {
    @ObservedObject private var networkMonitor = NetworkMonitor.shared

    var body: some View {
        SearchView()
    }
}

#Preview {
    ContentView()
}
