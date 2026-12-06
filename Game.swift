import Foundation

struct Game: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var title: String
    var subtitle: String
    var details: String
    var artworkName: String
    var accentHex: String
    var launchURL: String
    var launchKind: LaunchKind
    var isFavorite: Bool = false
    var lastPlayed: Date? = nil
    var addedAt: Date = .now

    enum LaunchKind: String, Codable, CaseIterable {
        case appURL = "App / Game URL"
        case web = "Web game / cloud service"
        case remotePlay = "Remote Play app"
        case unavailable = "Information only"
    }

    var canLaunch: Bool {
        launchKind != .unavailable && !launchURL.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    static let samples: [Game] = [
        Game(title: "ASTRO'S PLAYROOM", subtitle: "Adventure • Platformer", details: "A playful showcase of exploration and discovery. Add your own supported launch URL to connect this tile to an installed iOS app or service.", artworkName: "astro", accentHex: "3D9DFF", launchURL: "", launchKind: .unavailable),
        Game(title: "RETURNAL", subtitle: "Action • Roguelike", details: "A mysterious alien world rendered as a cinematic library entry. This tile is informational until you configure a compatible launch target.", artworkName: "returnal", accentHex: "8D55D9", launchURL: "", launchKind: .unavailable),
        Game(title: "RATCHET & CLANK", subtitle: "Action • Adventure", details: "A colorful adventure tile. Add a URL scheme for an installed compatible app, or a cloud gaming webpage.", artworkName: "ratchet", accentHex: "F08A37", launchURL: "", launchKind: .unavailable),
        Game(title: "GRAN TURISMO", subtitle: "Racing • Simulation", details: "A racing-inspired library entry. PS5 titles do not run natively on iPhone; use a supported remote-play or cloud service.", artworkName: "racing", accentHex: "27A8C7", launchURL: "", launchKind: .unavailable)
    ]
}
