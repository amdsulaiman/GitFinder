//
//  CustomHeader.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 26/09/25.
//

import SwiftUI

struct CustomHeader: View {
    let title: String
    var onSettingsTap: (() -> Void)? = nil

    var body: some View {
        HStack {
            Text(title)
                .font(.title2)
                .bold()
            
            Spacer()
            
            if let onSettingsTap = onSettingsTap {
                Button(action: onSettingsTap) {
                    Image(systemName: "gearshape.fill")
                        .font(.title2)
                        .foregroundColor(.blue)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color(.systemBackground).shadow(radius: 1))
    }
}
