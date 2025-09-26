
//
//  SettingsView.swift
//  GitFinder
//
//  Created by Mohammed Sulaiman on 25/09/25.
//
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Dark Mode")
                            .font(.headline)
                            .foregroundColor(.primary)
                        Text("Enable or disable dark mode for the app")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Toggle("", isOn: Binding(
                        get: { themeManager.currentTheme == .dark },
                        set: { themeManager.currentTheme = $0 ? .dark : .light }
                    ))
                    .labelsHidden()
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemBackground))
                        .shadow(color: Color.primary.opacity(0.2), radius: 6, x: 0, y: 4)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 0.8)
                        )
                )
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.top)
        }
    }
}


