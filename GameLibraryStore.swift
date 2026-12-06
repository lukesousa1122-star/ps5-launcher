import Foundation
import SwiftUI

@MainActor
final class GameLibraryStore: ObservableObject {
    @Published private(set) var games: [Game] = []
    @Published var selectedCollection = "All Games"
    private let storageKey = "launcher.games.v1"

    init() { load() }

    var visibleGames: [Game] {
        switch selectedCollection {
        case "Favorites": return games.filter(\.isFavorite)
        case "Recently Played": return games.filter { $0.lastPlayed != nil }.sorted { ($0.lastPlayed ?? .distantPast) > ($1.lastPlayed ?? .distantPast) }
        default: return games
        }
    }

    func add(_ game: Game) {
        games.insert(game, at: 0)
        save()
    }

    func update(_ game: Game) {
        guard let index = games.firstIndex(where: { $0.id == game.id }) else { return }
        games[index] = game
        save()
    }

    func delete(_ game: Game) {
        games.removeAll { $0.id == game.id }
        save()
    }

    func toggleFavorite(_ game: Game) {
        guard var updated = games.first(where: { $0.id == game.id }) else { return }
        updated.isFavorite.toggle()
        update(updated)
    }

    func markPlayed(_ game: Game) {
        guard var updated = games.first(where: { $0.id == game.id }) else { return }
        updated.lastPlayed = .now
        update(updated)
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([Game].self, from: data) else {
            games = Game.samples
            save()
            return
        }
        games = decoded
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(games) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
