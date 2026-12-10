import AVFoundation
import Foundation

@MainActor
final class SoundEngine {
    static let shared = SoundEngine()

    private let engine = AVAudioEngine()
    private let playerNode = AVAudioPlayerNode()
    private let synthesizer = AVSpeechSynthesizer()
    private let sampleRate: Double = 44_100
    private var isConfigured = false

    var isMuted: Bool = false

    private init() {
        configureIfNeeded()
    }

    private func configureIfNeeded() {
        guard !isConfigured else { return }
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try session.setActive(true)

            let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1)!
            engine.attach(playerNode)
            engine.connect(playerNode, to: engine.mainMixerNode, format: format)
            engine.mainMixerNode.outputVolume = 0.85
            try engine.start()
            isConfigured = true
        } catch {
            print("[SoundEngine] Audio setup failed: \(error)")
        }
    }

    /// Procedural tactile mechanical click with +/-4% anti-fatigue pitch jitter (Andy Farnell + Apple WWDC)
    func playTactileClick() {
        guard !isMuted else { return }
        configureIfNeeded()

        let duration = 0.055
        let frameCount = AVAudioFrameCount(sampleRate * duration)
        guard let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1),
              let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount),
              let channel = buffer.floatChannelData?[0] else { return }

        buffer.frameLength = frameCount
        let jitter = Double.random(in: 0.96...1.04)
        let startFreq = 240.0 * jitter
        let endFreq = 80.0 * jitter
        var phase = 0.0

        for i in 0..<Int(frameCount) {
            let t = Double(i) / sampleRate
            let progress = t / duration
            let freq = startFreq * pow(endFreq / startFreq, progress)
            phase += (2.0 * .pi * freq) / sampleRate

            // Triangle wave approximation
            let tri = (2.0 / .pi) * asin(sin(phase))
            // Fast 3ms attack + exponential decay
            let attack = min(1.0, t / 0.003)
            let decay = exp(-progress * 7.5)
            channel[i] = Float(tri * attack * decay * 0.35)
        }

        schedule(buffer)
    }

    /// Warm C5-E5-G5-B5 major 7th earcon chime
    func playGreetingChime() {
        guard !isMuted else { return }
        configureIfNeeded()

        let notes: [Double] = [523.25, 659.25, 783.99, 987.77]
        let step = 0.078
        let noteDuration = 0.42
        let totalDuration = Double(notes.count - 1) * step + noteDuration + 0.05
        let frameCount = AVAudioFrameCount(sampleRate * totalDuration)

        guard let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1),
              let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount),
              let channel = buffer.floatChannelData?[0] else { return }

        buffer.frameLength = frameCount
        for i in 0..<Int(frameCount) {
            channel[i] = 0
        }

        for (index, freq) in notes.enumerated() {
            let startSample = Int(Double(index) * step * sampleRate)
            let length = Int(noteDuration * sampleRate)
            for j in 0..<length {
                let sampleIndex = startSample + j
                guard sampleIndex < Int(frameCount) else { break }
                let t = Double(j) / sampleRate
                let attack = min(1.0, t / 0.012)
                let decay = exp(-(t / noteDuration) * 6.0)
                let sample = sin(2.0 * .pi * freq * t) * attack * decay * 0.22
                channel[sampleIndex] += Float(sample)
            }
        }

        schedule(buffer)
    }

    func speakGreeting() {
        guard !isMuted else { return }
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        let utterance = AVSpeechUtterance(string: "Hola Samuel. Tu aplicación nativa está funcionando en tu iPhone.")
        utterance.voice = AVSpeechSynthesisVoice(language: "es-MX") ?? AVSpeechSynthesisVoice(language: "es-ES")
        utterance.rate = 0.52
        utterance.pitchMultiplier = 1.02
        synthesizer.speak(utterance)
    }

    func stopAll() {
        playerNode.stop()
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
    }

    private func schedule(_ buffer: AVAudioPCMBuffer) {
        if !engine.isRunning {
            try? engine.start()
        }
        playerNode.scheduleBuffer(buffer, at: nil, options: [], completionHandler: nil)
        if !playerNode.isPlaying {
            playerNode.play()
        }
    }
}
