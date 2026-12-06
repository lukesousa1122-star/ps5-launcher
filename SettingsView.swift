import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var settings: SettingsStore
    @EnvironmentObject private var library: GameLibraryStore
    @State private var confirmReset = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Appearance") {
                    Picker("Theme", selection: $settings.theme) {
                        ForEach(settings.themes, id: \.self) { Text($0) }
                    }
                    Picker("Background", selection: $settings.backgroundStyle) {
                        ForEach(settings.backgrounds, id: \.self) { Text($0) }
                    }
                    HStack {
                        Text("Interface scale")
                        Slider(value: $settings.interfaceScale, in: 0.85...1.15, step: 0.05)
                    }
                }
                Section("Experience") {
                    Toggle("Animations", isOn: $settings.animationsEnabled)
                    Toggle("Sound effects", isOn: $settings.soundsEnabled)
                }
                Section("Storage") {
                    LabeledContent("Library entries", value: "\(library.games.count)")
                    LabeledContent("Saved preferences", value: "On this iPhone")
                }
                Section("Application") {
                    LabeledContent("Version", value: "1.0.0")
                    LabeledContent("Build", value: "1")
                    Button("Reset settings", role: .destructive) { confirmReset = true }
                }
            }.navigationTitle("Settings")
                .confirmationDialog("Reset all launcher settings?", isPresented: $confirmReset, titleVisibility: .visible) {
                    Button("Reset", role: .destructive) { settings.reset() }
                }
        }.preferredColorScheme(.dark)
    }
}
