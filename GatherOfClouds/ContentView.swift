import SwiftUI

struct ContentView: View {
    @AppStorage("playlistURL") private var savedURL = ""
    @State private var loadedURL: URL? = nil
    @State private var showingSettings = false

    var body: some View {
        ZStack(alignment: .topTrailing) {
            if let url = loadedURL {
                WebView(url: url)
            } else {
                emptyState
            }

            Button(action: { showingSettings = true }) {
                Image(systemName: "gearshape.fill")
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(8)
                    .background(.black.opacity(0.3))
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .padding(8)
        }
        .frame(minWidth: 300, minHeight: 200)
        .onAppear(perform: loadSavedURL)
        .sheet(isPresented: $showingSettings) {
            SettingsView { newURL in
                savedURL = newURL
                loadedURL = URL(string: newURL)
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "music.note.list")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)
            Text("No playlist loaded")
                .foregroundStyle(.secondary)
            Button("Open Settings") { showingSettings = true }
                .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(nsColor: .windowBackgroundColor))
    }

    private func loadSavedURL() {
        guard !savedURL.isEmpty, let url = URL(string: savedURL) else { return }
        loadedURL = url
    }
}
