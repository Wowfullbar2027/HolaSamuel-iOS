import SwiftUI

struct GreetingView: View {
    @State private var viewModel = GreetingViewModel()

    private var isOrbActive: Bool {
        viewModel.phase != .idle
    }

    var body: some View {
        ZStack {
            backgroundLayer

            VStack(spacing: 0) {
                topBar

                Spacer()

                heroSection

                Spacer()

                thumbZoneControls
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 18)
        }
    }

    private var backgroundLayer: some View {
        ZStack {
            Color(red: 0.043, green: 0.051, blue: 0.078)
                .ignoresSafeArea()

            RadialGradient(
                colors: [
                    Color(red: 0.31, green: 0.55, blue: 1.0).opacity(0.22),
                    Color.clear
                ],
                center: .top,
                startRadius: 20,
                endRadius: 360
            )
            .ignoresSafeArea()
        }
    }

    private var topBar: some View {
        HStack {
            HStack(spacing: 8) {
                Circle()
                    .fill(Color(red: 0.20, green: 0.83, blue: 0.60))
                    .frame(width: 8, height: 8)
                    .shadow(color: Color(red: 0.20, green: 0.83, blue: 0.60).opacity(0.8), radius: 6)

                Text("App Nativa iOS")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.72))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 9)
            .background(Color.white.opacity(0.06))
            .clipShape(Capsule())

            Spacer()

            Button {
                viewModel.toggleMute()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: viewModel.isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                    Text(viewModel.isMuted ? "OFF" : "ON")
                }
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, 14)
                .frame(minWidth: 44, minHeight: 44)
                .background(Color.white.opacity(0.08))
                .clipShape(Capsule())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(viewModel.isMuted ? "Activar sonido" : "Silenciar sonido")
        }
    }

    private var heroSection: some View {
        VStack(spacing: 18) {
            ZStack {
                RoundedRectangle(cornerRadius: 34, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.16, green: 0.21, blue: 0.34),
                                Color(red: 0.08, green: 0.11, blue: 0.18)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 116, height: 116)
                    .overlay(
                        RoundedRectangle(cornerRadius: 34, style: .continuous)
                            .strokeBorder(Color.white.opacity(isOrbActive ? 0.38 : 0.16), lineWidth: 1)
                    )
                    .shadow(
                        color: Color(red: 0.31, green: 0.55, blue: 1.0).opacity(isOrbActive ? 0.72 : 0.32),
                        radius: isOrbActive ? 28 : 18,
                        y: 12
                    )

                Text("👋")
                    .font(.system(size: 48))
                    .rotationEffect(.degrees(isOrbActive ? 14 : 0))
            }
            .scaleEffect(isOrbActive ? 1.08 : 1.0)
            .animation(.spring(response: 0.28, dampingFraction: 0.62), value: isOrbActive)

            Text(viewModel.headline)
                .font(.system(size: 38, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text(viewModel.subtitle)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.65))
                .multilineTextAlignment(.center)
                .frame(maxWidth: 300)

            Text("Toques verificados: \(viewModel.tapCount)")
                .font(.system(size: 14, weight: .medium, design: .monospaced))
                .foregroundStyle(Color(red: 0.52, green: 0.72, blue: 1.0))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
    }

    private var thumbZoneControls: some View {
        VStack(spacing: 12) {
            Button {
                viewModel.triggerGreeting()
            } label: {
                Label("Saludar con sonido y voz", systemImage: "waveform")
            }
            .buttonStyle(TactileButtonStyle(variant: .primary))

            Button {
                viewModel.triggerTactileTone()
            } label: {
                Label("Tocar tono táctil", systemImage: "hand.tap.fill")
            }
            .buttonStyle(TactileButtonStyle(variant: .secondary))
        }
    }
}
