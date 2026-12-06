import SwiftUI

struct ControlCenterView: View {
    @EnvironmentObject private var settings: SettingsStore
    @Environment(\.dismiss) private var dismiss
    @State private var brightness = 0.75
    @State private var volume = 0.55

    var body: some View {
        ZStack {
            LauncherBackground(style: settings.backgroundStyle).ignoresSafeArea()
            VStack(alignment: .leading, spacing: 22) {
                HStack {
                    Text("Control Center").font(.title2.bold())
                    Spacer()
                    Button { dismiss() } label: { Image(systemName: "xmark").padding(10).background(.white.opacity(0.12), in: Circle()) }
                }
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    ControlTile(icon: "person.2.fill", title: "Friends", subtitle: "Social shortcuts")
                    ControlTile(icon: "arrow.down.circle.fill", title: "Downloads", subtitle: "No active downloads")
                    ControlTile(icon: "bell.fill", title: "Notifications", subtitle: "You're all caught up")
                    ControlTile(icon: "gamecontroller.fill", title: "Game Library", subtitle: "Your collection")
                }
                VStack(alignment: .leading, spacing: 8) {
                    Label("Audio level", systemImage: "speaker.wave.2.fill")
                    Slider(value: $volume)
                    Label("Display brightness", systemImage: "sun.max.fill")
                    Slider(value: $brightness)
                }.padding(17).background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))
                Toggle("Interface animations", isOn: $settings.animationsEnabled)
                Toggle("Interface sounds", isOn: $settings.soundsEnabled)
                Spacer()
            }.padding(22)
        }.presentationDetents([.medium, .large]).preferredColorScheme(.dark)
    }
}

private struct ControlTile: View {
    let icon: String
    let title: String
    let subtitle: String
    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            Image(systemName: icon).font(.title2)
            Text(title).font(.headline)
            Text(subtitle).font(.caption).foregroundStyle(.white.opacity(0.55))
        }.frame(maxWidth: .infinity, minHeight: 105, alignment: .leading).padding(14)
            .background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))
    }
}
