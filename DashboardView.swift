import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var library: GameLibraryStore
    @EnvironmentObject private var settings: SettingsStore
    @State private var section = "Games"
    @State private var selectedGame: Game?
    @State private var showingControlCenter = false
    @State private var showingAddGame = false
    @State private var showingSettings = false

    private let sections = ["Games", "Media", "Library"]

    var body: some View {
        ZStack {
            LauncherBackground(style: settings.backgroundStyle).ignoresSafeArea()
            VStack(spacing: 0) {
                header
                HStack(spacing: 30) {
                    ForEach(sections, id: \.self) { item in
                        Button { withAnimation(.spring(response: 0.35)) { section = item } } label: {
                            VStack(spacing: 8) {
                                Text(item).font(.system(size: 17, weight: section == item ? .bold : .medium))
                                    .foregroundStyle(section == item ? .white : .white.opacity(0.55))
                                Capsule().fill(section == item ? Color.white : .clear).frame(height: 3)
                            }
                        }.buttonStyle(.plain)
                    }
                    Spacer()
                    Button { showingControlCenter = true } label: {
                        Image(systemName: "slider.horizontal.3").font(.title3).foregroundStyle(.white)
                            .padding(12).background(.white.opacity(0.1), in: Circle())
                    }
                }.padding(.horizontal, 24).padding(.top, 24)

                if section == "Games" { gamesContent }
                else if section == "Library" { libraryContent }
                else { mediaContent }
                Spacer(minLength: 10)
            }
        }
        .sheet(item: $selectedGame) { game in GameDetailsView(game: game) }
        .sheet(isPresented: $showingControlCenter) { ControlCenterView() }
        .sheet(isPresented: $showingAddGame) { AddGameView() }
        .sheet(isPresented: $showingSettings) { SettingsView() }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("WELCOME BACK").font(.system(size: 10, weight: .bold, design: .rounded)).tracking(2).foregroundStyle(.white.opacity(0.55))
                Text("Good evening").font(.system(size: 25, weight: .semibold, design: .rounded))
            }
            Spacer()
            HStack(spacing: 14) {
                Button { showingSettings = true } label: { Image(systemName: "gearshape.fill").font(.system(size: 18)).foregroundStyle(.white.opacity(0.85)) }
                Image(systemName: "person.crop.circle.fill").font(.system(size: 34)).foregroundStyle(.white.opacity(0.9))
            }
        }.padding(.horizontal, 24).padding(.top, 16)
    }

    private var gamesContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Text("Recently played").font(.system(size: 21, weight: .semibold))
                Spacer()
                Button("Add game") { showingAddGame = true }
                    .font(.system(size: 13, weight: .semibold))
                    .padding(.horizontal, 14).padding(.vertical, 9)
                    .background(.white.opacity(0.12), in: Capsule())
            }.padding(.horizontal, 24).padding(.top, 28)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(library.games) { game in
                        Button { selectedGame = game } label: { GameTile(game: game, width: 245, height: 330) }
                            .buttonStyle(.plain)
                    }
                }.padding(.horizontal, 24)
            }
            HStack {
                Text("Your collection").font(.system(size: 20, weight: .semibold))
                Spacer()
                Text("\(library.games.count) GAMES").font(.system(size: 10, weight: .bold)).tracking(1.5).foregroundStyle(.white.opacity(0.5))
            }.padding(.horizontal, 24).padding(.top, 8)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(["All Games", "Favorites", "Recently Played"], id: \.self) { item in
                        Button { library.selectedCollection = item } label: {
                            Text(item).font(.system(size: 13, weight: .semibold))
                                .padding(.horizontal, 16).padding(.vertical, 10)
                                .background(library.selectedCollection == item ? .white.opacity(0.23) : .white.opacity(0.08), in: Capsule())
                        }.buttonStyle(.plain)
                    }
                }.padding(.horizontal, 24)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(library.visibleGames) { game in
                        Button { selectedGame = game } label: { GameTile(game: game, width: 150, height: 190) }
                            .buttonStyle(.plain)
                    }
                }.padding(.horizontal, 24)
            }
        }
    }

    private var libraryContent: some View {
        List {
            ForEach(library.games) { game in
                Button { selectedGame = game } label: {
                    HStack(spacing: 14) {
                        GameArtwork(game: game).frame(width: 64, height: 78).clipShape(RoundedRectangle(cornerRadius: 10))
                        VStack(alignment: .leading, spacing: 5) {
                            Text(game.title).font(.headline).foregroundStyle(.white)
                            Text(game.subtitle).font(.caption).foregroundStyle(.white.opacity(0.55))
                        }
                        Spacer()
                        Image(systemName: game.isFavorite ? "heart.fill" : "chevron.right")
                            .foregroundStyle(game.isFavorite ? .pink : .white.opacity(0.5))
                    }.padding(.vertical, 5)
                }.listRowBackground(Color.white.opacity(0.06))
            }.onDelete { offsets in offsets.map { library.visibleGames[$0] }.forEach(library.delete) }
        }.scrollContentBackground(.hidden).padding(.top, 15)
    }

    private var mediaContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Media").font(.largeTitle.bold()).padding(.top, 35)
            Text("Your entertainment shortcuts").foregroundStyle(.white.opacity(0.6))
            MediaShortcut(title: "YouTube", symbol: "play.rectangle.fill", url: "youtube://")
            MediaShortcut(title: "Apple TV", symbol: "tv.fill", url: "https://tv.apple.com")
            MediaShortcut(title: "Twitch", symbol: "dot.radiowaves.left.and.right", url: "https://www.twitch.tv")
            Spacer()
        }.padding(.horizontal, 24)
    }
}
