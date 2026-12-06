import SwiftUI

struct AddGameView: View {
    @EnvironmentObject private var library: GameLibraryStore
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var subtitle = "Custom game"
    @State private var details = "Added to your launcher library."
    @State private var launchURL = ""
    @State private var kind: Game.LaunchKind = .unavailable
    @State private var accent = "397FE8"

    var body: some View {
        NavigationStack {
            Form {
                Section("Game information") {
                    TextField("Title", text: $title)
                    TextField("Subtitle", text: $subtitle)
                    TextField("Description", text: $details, axis: .vertical)
                }
                Section("Launch target") {
                    Picker("Method", selection: $kind) {
                        ForEach(Game.LaunchKind.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                    }
                    TextField("URL or app scheme", text: $launchURL).textInputAutocapitalization(.never).keyboardType(.URL)
                    Text("Use a URL scheme documented by the app, or an https:// cloud gaming URL. iOS cannot run PS5 games natively.")
                        .font(.caption).foregroundStyle(.secondary)
                }
                Section {
                    Button("Add to library") {
                        let game = Game(title: title.trimmingCharacters(in: .whitespacesAndNewlines),
                                        subtitle: subtitle, details: details, artworkName: "custom",
                                        accentHex: accent, launchURL: launchURL, launchKind: kind)
                        library.add(game)
                        dismiss()
                    }.disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }.navigationTitle("Add Game").navigationBarTitleDisplayMode(.inline)
                .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Cancel") { dismiss() } } }
        }.preferredColorScheme(.dark)
    }
}
