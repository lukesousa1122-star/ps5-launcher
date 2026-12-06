import SwiftUI

struct LauncherBackground: View {
    let style: String
    var body: some View {
        ZStack {
            LinearGradient(colors: style == "Violet" ? [Color(hex:"17102D"), Color(hex:"090D1B"), .black] :
                style == "Ocean" ? [Color(hex:"063B63"), Color(hex:"07172C"), .black] :
                [Color(hex:"123C70"), Color(hex:"07182F"), Color(hex:"030711")],
                startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(Color.blue.opacity(0.18)).frame(width: 300).blur(radius: 90).offset(x: 140, y: -230)
            Circle().fill(Color.cyan.opacity(0.10)).frame(width: 260).blur(radius: 80).offset(x: -160, y: 180)
        }
    }
}

struct GameArtwork: View {
    let game: Game
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(hex: game.accentHex), Color(hex: "10182D"), .black],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().stroke(.white.opacity(0.22), lineWidth: 1).frame(width: 150).offset(x: 50, y: -35)
            Circle().fill(.white.opacity(0.10)).frame(width: 110).blur(radius: 1).offset(x: -45, y: 30)
            VStack(alignment: .leading, spacing: 8) {
                Spacer()
                Text(game.title).font(.system(size: 19, weight: .black, design: .rounded))
                    .foregroundStyle(.white).lineLimit(3).minimumScaleFactor(0.65)
                Text(game.subtitle.uppercased()).font(.system(size: 8, weight: .bold)).tracking(1.3).foregroundStyle(.white.opacity(0.7))
            }.padding(14).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        }
    }
}

struct GameTile: View {
    let game: Game
    let width: CGFloat
    let height: CGFloat
    var body: some View {
        GameArtwork(game: game).frame(width: width, height: height)
            .clipShape(RoundedRectangle(cornerRadius: 17))
            .overlay(RoundedRectangle(cornerRadius: 17).stroke(.white.opacity(0.13), lineWidth: 1))
            .shadow(color: Color(hex: game.accentHex).opacity(0.18), radius: 16, y: 8)
    }
}

struct MediaShortcut: View {
    let title: String
    let symbol: String
    let url: String
    var body: some View {
        Button {
            guard let target = URL(string: url) else { return }
            UIApplication.shared.open(target)
        } label: {
            HStack {
                Image(systemName: symbol).font(.title2).frame(width: 45)
                Text(title).font(.headline)
                Spacer()
                Image(systemName: "arrow.up.right").foregroundStyle(.white.opacity(0.5))
            }.padding(17).background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 15))
        }.buttonStyle(.plain)
    }
}
