import Foundation
import Observation

enum GreetingPhase: Equatable {
    case idle
    case greeting
    case pulse
}

@MainActor
@Observable
final class GreetingViewModel {
    private(set) var phase: GreetingPhase = .idle
    private(set) var tapCount: Int = 0
    private(set) var isMuted: Bool = false

    private let sound = SoundEngine.shared
    private let haptics = HapticsEngine.shared

    var headline: String {
        tapCount == 0 ? "Hola Samuel" : "¡Hola Samuel!"
    }

    var subtitle: String {
        switch phase {
        case .idle:
            return "App nativa SwiftUI lista en tu iPhone 12. Toca abajo para probar audio y háptica."
        case .greeting:
            return "Saludo nativo ejecutado con AVAudioEngine y CoreHaptics."
        case .pulse:
            return "Tono táctil procedural disparado al instante."
        }
    }

    func triggerGreeting() {
        tapCount += 1
        phase = .greeting
        haptics.playSuccessBurst()
        sound.playGreetingChime()

        Task {
            try? await Task.sleep(for: .milliseconds(260))
            sound.speakGreeting()
            try? await Task.sleep(for: .milliseconds(700))
            if phase == .greeting {
                phase = .idle
            }
        }
    }

    func triggerTactileTone() {
        tapCount += 1
        phase = .pulse
        haptics.playTap()
        sound.playTactileClick()

        Task {
            try? await Task.sleep(for: .milliseconds(320))
            if phase == .pulse {
                phase = .idle
            }
        }
    }

    func toggleMute() {
        isMuted.toggle()
        sound.isMuted = isMuted
        if isMuted {
            sound.stopAll()
        } else {
            haptics.playTap()
            sound.playTactileClick()
        }
    }
}
