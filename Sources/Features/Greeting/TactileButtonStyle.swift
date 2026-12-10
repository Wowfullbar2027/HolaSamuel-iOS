import SwiftUI

enum TactileButtonVariant {
    case primary
    case secondary
}

struct TactileButtonStyle: ButtonStyle {
    var variant: TactileButtonVariant = .primary

    func makeBody(configuration: Configuration) -> some View {
        let isPressed = configuration.isPressed

        configuration.label
            .font(.system(size: variant == .primary ? 17 : 15, weight: .semibold, design: .rounded))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(minHeight: variant == .primary ? 58 : 50)
            .background(backgroundGradient)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .strokeBorder(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(isPressed ? 0.14 : 0.30),
                                Color.black.opacity(0.28)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: 1
                    )
            )
            .shadow(
                color: shadowColor.opacity(isPressed ? 0.25 : 0.55),
                radius: isPressed ? 4 : 16,
                x: 0,
                y: isPressed ? 2 : 10
            )
            .scaleEffect(isPressed ? 0.96 : 1.0)
            .offset(y: isPressed ? 1.5 : 0)
            .animation(.spring(response: 0.2, dampingFraction: 0.72), value: isPressed)
    }

    private var backgroundGradient: LinearGradient {
        switch variant {
        case .primary:
            return LinearGradient(
                colors: [
                    Color(red: 0.36, green: 0.59, blue: 1.0),
                    Color(red: 0.22, green: 0.45, blue: 0.90)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        case .secondary:
            return LinearGradient(
                colors: [
                    Color(red: 0.16, green: 0.19, blue: 0.26),
                    Color(red: 0.10, green: 0.12, blue: 0.18)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }

    private var shadowColor: Color {
        switch variant {
        case .primary:
            return Color(red: 0.22, green: 0.45, blue: 0.90)
        case .secondary:
            return Color.black
        }
    }
}
