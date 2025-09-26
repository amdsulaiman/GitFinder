//
//  NetworkMonitor.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import Foundation
import Network
import Combine

class NetworkMonitor: ObservableObject {
    static let shared = NetworkMonitor()
    
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitor")
    
    @Published var isConnected: Bool = true
    
    private init() {
        monitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                self?.isConnected = path.status == .satisfied
            }
        }
        monitor.start(queue: queue)
    }
    
    func retryConnection() {
        // Optional: trigger path check manually
        isConnected = monitor.currentPath.status == .satisfied
    }
}
