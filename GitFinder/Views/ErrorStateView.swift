//
//  ErrorStateView.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//

import SwiftUI

struct ErrorStateView: View {
    let message: String
    let systemImage: String
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 50))
                .foregroundColor(.orange)
            
            Text(message)
                .font(.headline)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
        }
        .padding()
    }
}
