import Foundation

struct Playlist: Codable, Identifiable {
    let name: String
    let url: String
    var id: String { url }
}

func loadPlaylists() -> [Playlist] {
    guard let url = Bundle.main.url(forResource: "playlists", withExtension: "json"),
          let data = try? Data(contentsOf: url),
          let playlists = try? JSONDecoder().decode([Playlist].self, from: data)
    else { return [] }
    return playlists
}
