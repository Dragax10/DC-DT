import SwiftUI

// Barre de navigation flottante : Accueil · Contrats · [SOS] · Sinistres · Aide

struct AFATabBar: View {
    @Binding var selection: AppTab
    var onSOS: () -> Void

    var body: some View {
        ZStack(alignment: .top) {
            HStack(spacing: 0) {
                tab(.home, "Accueil", "house")
                tab(.contracts, "Contrats", "doc.text")
                Color.clear.frame(width: 77).accessibilityHidden(true) // emplacement SOS
                tab(.claims, "Sinistres", "list.clipboard")
                tab(.help, "Aide", "lifepreserver")
            }
            .padding(.horizontal, 6)
            .frame(height: 72)
            .frame(maxWidth: .infinity)
            .background(
                Capsule(style: .continuous)
                    .fill(AFAColor.surface)
                    .shadow(color: AFAColor.shadow.opacity(0.10), radius: 12, y: 8)
            )
            .padding(.top, 20)
            .sensoryFeedback(.selection, trigger: selection)

            SOSButton(action: onSOS)
        }
        .frame(height: 92)
    }

    private func tab(_ value: AppTab, _ title: String, _ symbol: String) -> some View {
        let selected = selection == value
        return Button {
            selection = value
        } label: {
            VStack(spacing: 2) {
                Image(systemName: symbol)
                    .symbolVariant(selected ? .fill : .none)
                    .font(.system(size: 20, weight: .regular))
                    .frame(width: 24, height: 24)
                Text(title)
                    .font(AFAFont.inter(.medium, 14, relativeTo: .caption))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                Capsule()
                    .fill(selected ? AFAColor.brand : .clear)
                    .frame(width: 28, height: 4)
                    .padding(.top, 4)
            }
            .foregroundStyle(selected ? AFAColor.brand : AFAColor.textSecondary)
            .frame(maxWidth: .infinity, minHeight: 72)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

// MARK: - Bouton SOS (verre surélevé, cœur rouge)

struct SOSButton: View {
    var action: () -> Void
    @State private var taps = 0

    var body: some View {
        Button {
            taps += 1
            action()
        } label: {
            ZStack {
                // Anneau de verre
                Circle()
                    .fill(.ultraThinMaterial)
                    .overlay(Circle().fill(Color.white.opacity(0.62)))
                    .overlay(Circle().strokeBorder(Color.white.opacity(0.60), lineWidth: 0.7))
                    .frame(width: 72, height: 72)
                    .shadow(color: AFAColor.shadow.opacity(0.16), radius: 8, y: 5.5)

                // Cœur rouge (#981222 en base)
                Circle()
                    .fill(AFAColor.sos)
                    .overlay(
                        Circle().fill(LinearGradient(
                            stops: [
                                .init(color: Color(hex: 0xE42A44, opacity: 0.89), location: 0),
                                .init(color: Color(hex: 0xC41732, opacity: 0.96), location: 0.43),
                                .init(color: Color(hex: 0x730B20, opacity: 0.96), location: 1)
                            ],
                            startPoint: .top, endPoint: .bottom))
                    )
                    .overlay(
                        Circle().strokeBorder(LinearGradient(
                            stops: [
                                .init(color: Color.white.opacity(0.48), location: 0),
                                .init(color: Color(hex: 0xFF9BA7, opacity: 0.12), location: 0.48),
                                .init(color: Color(hex: 0x6B0E1F, opacity: 0.54), location: 1)
                            ],
                            startPoint: .top, endPoint: .bottom), lineWidth: 1)
                    )
                    .frame(width: 58, height: 58)
                    .shadow(color: Color(hex: 0x991221, opacity: 0.40), radius: 5.5, y: 4)

                Text("SOS")
                    .font(AFAFont.inter(.displayBold, 16.6, relativeTo: .headline))
                    .tracking(0.33)
                    .foregroundStyle(.white)
            }
            .contentShape(Circle())
        }
        .buttonStyle(PressScaleStyle())
        .sensoryFeedback(.impact(weight: .heavy), trigger: taps)
        .accessibilityLabel("SOS, appeler l’assistance")
        .accessibilityHint("Ouvre les choix : appeler, être rappelé ou écrire.")
    }
}

struct PressScaleStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

#Preview {
    VStack {
        Spacer()
        AFATabBar(selection: .constant(.home), onSOS: {})
            .padding(.horizontal, 20)
    }
    .background(AFAColor.background)
}
