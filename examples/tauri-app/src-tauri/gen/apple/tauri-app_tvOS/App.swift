import SwiftUI

@main
struct TauriTvOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "tv")
                .font(.system(size: 80))
                .foregroundColor(.accentColor)
            Text("tauri-app")
                .font(.headline)
            Text("tvOS target placeholder — no WebView available on this platform.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(48)
    }
}
