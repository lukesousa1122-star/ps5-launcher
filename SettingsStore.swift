import Foundation
import SwiftUI

@MainActor
final class SettingsStore: ObservableObject {
    @AppStorage("launcher.theme") var theme = "Midnight"
    @AppStorage("launcher.animations") var animationsEnabled = true
    @AppStorage("launcher.sounds") var soundsEnabled = true
    @AppStorage("launcher.scale") var interfaceScale = 1.0
    @AppStorage("launcher.background") var backgroundStyle = "Blue Aurora"

    let themes = ["Midnight", "Ocean", "Violet"]
    let backgrounds = ["Blue Aurora", "Deep Space", "Minimal Gradient"]

    func reset() {
        theme = "Midnight"
        animationsEnabled = true
        soundsEnabled = true
        interfaceScale = 1.0
        backgroundStyle = "Blue Aurora"
    }
}
