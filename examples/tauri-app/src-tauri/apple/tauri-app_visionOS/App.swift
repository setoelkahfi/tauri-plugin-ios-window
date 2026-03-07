//
//  App.swift
//  tauri-app
//
//  Created by Seto Elkahfi on 2026-03-06.
//  Copyright © 2026 Onde Inference. All rights reserved.
//

import SwiftUI

@main
struct TauriVisionOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "visionpro")
                .font(.system(size: 80))
                .foregroundColor(.accentColor)
            Text("tauri-app")
                .font(.headline)
            Text("visionOS target placeholder — native UI only.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(48)
    }
}
