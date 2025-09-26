//
//  NoNetworkView.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import SwiftUI

struct NoNetworkView: View {
    var onRetry: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "wifi.slash")
                .font(.system(size: 40))
                .foregroundColor(.red)
            
            Text("No Internet Connection")
                .font(.headline)
                .foregroundColor(.primary)
            
            if let onRetry = onRetry {
                Button(action: onRetry) {
                    Text("Retry")
                        .font(.subheadline)
                        .padding(8)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(radius: 4)
        )
        .padding(.top, 50)
        .transition(.move(edge: .top).combined(with: .opacity))
    }
}

