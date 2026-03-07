//
//  App.swift
//  tauri-app
//
//  Created by Seto Elkahfi on 2026-03-06.
//  Copyright © 2026 Onde Inference. All rights reserved.
//

import SwiftUI

@main
struct TauriWatchOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Image(systemName: "applewatch")
                    .font(.system(size: 40))
                    .foregroundColor(.accentColor)
                Text("tauri-app")
                    .font(.headline)
                Text("watchOS target — native UI only.")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
    }
}
