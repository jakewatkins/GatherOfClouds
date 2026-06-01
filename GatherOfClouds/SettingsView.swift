import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    let onLoad: (String) -> Void

    private let playlists = loadPlaylists()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Select a Playlist")
                .font(.headline)
                .padding()

            Divider()

            List(playlists) { playlist in
                Button(playlist.name) {
                    onLoad(playlist.url)
                    dismiss()
                }
                .buttonStyle(.plain)
                .padding(.vertical, 4)
            }
            .listStyle(.plain)

            Divider()

            HStack {
                Spacer()
                Button("Cancel") { dismiss() }
                    .keyboardShortcut(.cancelAction)
                    .padding()
            }
        }
        .frame(width: 300, height: 260)
    }
}
