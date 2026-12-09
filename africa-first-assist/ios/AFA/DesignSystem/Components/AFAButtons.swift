import SwiftUI

/// Bouton principal : fond `brand`, texte blanc (4,8:1), pilule, hauteur ≥ 48.
struct AFAPrimaryButtonStyle: ButtonStyle {
    var fill: Color = AFAColor.brand

    func makeBody(configuration: Configuration) -> some View {
        StyledBody(configuration: configuration, fill: fill)
    }

    private struct StyledBody: View {
        let configuration: ButtonStyleConfiguration
        let fill: Color
        @Environment(\.isEnabled) private var isEnabled

        var body: some View {
            configuration.label
                .afaFont(.bodyStrong)
                .multilineTextAlignment(.center)
                .foregroundStyle(isEnabled ? Color.white : AFAColor.textSecondary)
                .padding(.horizontal, 24)
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity, minHeight: 52)
                .background(isEnabled ? fill : AFAColor.surfaceMuted, in: Capsule())
                .opacity(configuration.isPressed ? 0.85 : 1)
                .scaleEffect(configuration.isPressed ? 0.98 : 1)
                .contentShape(Capsule())
        }
    }
}

/// Bouton secondaire : contour, texte `accent`.
struct AFASecondaryButtonStyle: ButtonStyle {
    var fullWidth = true

    func makeBody(configuration: Configuration) -> some View {
        StyledBody(configuration: configuration, fullWidth: fullWidth)
    }

    private struct StyledBody: View {
        let configuration: ButtonStyleConfiguration
        let fullWidth: Bool
        @Environment(\.isEnabled) private var isEnabled

        var body: some View {
            configuration.label
                .afaFont(.bodyStrong)
                .multilineTextAlignment(.center)
                .foregroundStyle(isEnabled ? AFAColor.accent : AFAColor.textSecondary)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .frame(maxWidth: fullWidth ? .infinity : nil, minHeight: 48)
                .background(AFAColor.surface, in: Capsule())
                .overlay(Capsule().strokeBorder(isEnabled ? AFAColor.accent : AFAColor.divider, lineWidth: 1.5))
                .opacity(configuration.isPressed ? 0.7 : 1)
                .contentShape(Capsule())
        }
    }
}

/// Bouton lien : texte `accent`, sans fond, cible ≥ 48.
struct AFALinkButtonStyle: ButtonStyle {
    /// Vrai si le lien est posé sur le fond gris (utilise `accentOnBackground`, 4,8:1).
    var onBackground = false
    var caps = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .afaFont(caps ? .capsLink : .bodyStrong)
            .foregroundStyle(onBackground ? AFAColor.accentOnBackground : AFAColor.accent)
            .frame(minHeight: 48)
            .contentShape(Rectangle())
            .opacity(configuration.isPressed ? 0.6 : 1)
    }
}

extension ButtonStyle where Self == AFAPrimaryButtonStyle {
    static var afaPrimary: AFAPrimaryButtonStyle { AFAPrimaryButtonStyle() }
    /// Réservé à l'appel SOS (feuille SOS, SOS compact). Jamais ailleurs.
    static var afaSOS: AFAPrimaryButtonStyle { AFAPrimaryButtonStyle(fill: AFAColor.sos) }
}

extension ButtonStyle where Self == AFASecondaryButtonStyle {
    static var afaSecondary: AFASecondaryButtonStyle { AFASecondaryButtonStyle() }
    static var afaSecondaryCompact: AFASecondaryButtonStyle { AFASecondaryButtonStyle(fullWidth: false) }
}

extension ButtonStyle where Self == AFALinkButtonStyle {
    static var afaLink: AFALinkButtonStyle { AFALinkButtonStyle() }
    static var afaLinkOnBackground: AFALinkButtonStyle { AFALinkButtonStyle(onBackground: true) }
    static var afaCapsLink: AFALinkButtonStyle { AFALinkButtonStyle(caps: true) }
}

/// Libellé de bouton avec icône.
struct AFAButtonLabel: View {
    let title: LocalizedStringKey
    var icon: AFAIcon?

    init(_ title: LocalizedStringKey, icon: AFAIcon? = nil) {
        self.title = title
        self.icon = icon
    }

    var body: some View {
        HStack(spacing: 8) {
            if let icon { AFAIconView(icon: icon, size: 22) }
            Text(title)
        }
    }
}

#Preview("Boutons") {
    VStack(spacing: 16) {
        Button {} label: { AFAButtonLabel("Confirmer et envoyer") }
            .buttonStyle(.afaPrimary)
        Button {} label: { AFAButtonLabel("Confirmer et envoyer") }
            .buttonStyle(.afaPrimary).disabled(true)
        Button {} label: { AFAButtonLabel("Appeler l'assistance", icon: .call) }
            .buttonStyle(.afaSOS)
        Button {} label: { AFAButtonLabel("Être rappelé", icon: .phoneCallback) }
            .buttonStyle(.afaSecondary)
        Button {} label: { Text("Suivre") }
            .buttonStyle(.afaSecondaryCompact)
        Button {} label: { Text("Voir mon contrat") }
            .buttonStyle(.afaLink)
        Button {} label: { Text("DÉCLARER UN SINISTRE") }
            .buttonStyle(.afaCapsLink)
    }
    .padding(20)
    .background(AFAColor.background)
}
