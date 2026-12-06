import SwiftUI

struct GameDetailsView: View {
    @EnvironmentObject private var library: GameLibraryStore
    @Environment(\.dismiss) private var dismiss
    @State var game: Game
    @State private var launchMessage: String?

    var body: some View {
        ZStack {
            LauncherBackground(style: "Blue Aurora").ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        Button { dismiss() } label: { Image(systemName: "xmark").padding(12).background(.white.opacity(0.12), in: Circle()) }
                        Spacer()
                        Button { library.toggleFavorite(game); game.isFavorite.toggle() } label: {
                            Image(systemName: game.isFavorite ? "heart.fill" : "heart").padding(12).background(.white.opacity(0.12), in: Circle())
                        }
                    }.padding(.top, 12)
                    GameArtwork(game: game).frame(height: 330).clipShape(RoundedRectangle(cornerRadius: 22))
                    Text(game.title).font(.system(size: 29, weight: .bold, design: .rounded))
                    Text(game.subtitle).foregroundStyle(.white.opacity(0.6))
                    Text(game.details).foregroundStyle(.white.opacity(0.8)).lineSpacing(5)
                    Button(action: launch) {
                        HStack { Image(systemName: "play.fill"); Text(game.canLaunch ? "PLAY" : "SET UP LAUNCH") }
                            .font(.system(size: 15, weight: .bold)).tracking(1)
                            .frame(maxWidth: .infinity).padding(17)
                            .background(LinearGradient(colors: [Color(hex: game.accentHex), .blue], startPoint: .leading, endPoint: .trailing), in: Capsule())
                    }.buttonStyle(.plain)
                    Text("Launch method: \(game.launchKind.rawValue)").font(.caption).foregroundStyle(.white.opacity(0.55))
                    if let launchMessage { Text(launchMessage).font(.footnote).foregroundStyle(.yellow) }
                }.padding(22)
            }
        }.preferredColorScheme(.dark)
    }

    private func launch() {
        guard game.canLaunch, let url = URL(string: game.launchURL) else {
            launchMessage = "No launch target configured. Edit this game and add a supported app URL or web address."
            return
        }
        if game.launchKind == .web, !game.launchURL.lowercased().hasPrefix("https://") {
            launchMessage = "For web services, use a secure https:// address."
            return
        }
        UIApplication.shared.open(url) { success in
            if success { library.markPlayed(game) }
            else { launchMessage = "iOS could not open this launch target. Check that the app is installed and the URL is supported." }
        }
    }
}
