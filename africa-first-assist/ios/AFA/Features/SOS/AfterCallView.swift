import SwiftUI

/// Après l'appel (S02) : « Si votre appel a abouti, vous allez recevoir un SMS ».
struct AfterCallView: View {
    var onClose: () -> Void
    var onOpenSMSLink: () -> Void
    @Environment(AppModel.self) private var model
    @State private var showsRetry = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ZStack {
                    Circle().fill(AFAColor.surfaceMuted)
                    AFAIconView(icon: .sms, size: 32)
                        .foregroundStyle(AFAColor.accent)
                }
                .frame(width: 72, height: 72)
                .padding(.top, 12)

                Text("Si votre appel a abouti, vous allez recevoir un SMS")
                    .afaFont(.screenTitle)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)

                VStack(alignment: .leading, spacing: 12) {
                    bullet(.shareLocation, "Un lien pour partager votre position avec l'agent.")
                    bullet(.schedule, "Un lien pour suivre l'aide jusqu'à son arrivée.")
                }
                .afaCard()

                Text("L'application n'a rien envoyé : c'est l'assistance qui vous écrit.")
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)

                Button("J'ai compris", action: onClose)
                    .buttonStyle(.afaPrimary)

                if showsRetry {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Essayez de nouveau, ou demandez à être rappelé.")
                            .afaFont(.body)
                            .foregroundStyle(AFAColor.textPrimary)
                        CallAssistanceButton(kind: .sos)
                    }
                    .afaCard()
                } else {
                    Button("Je n'ai pas pu joindre l'assistance") { withAnimation { showsRetry = true } }
                        .buttonStyle(.afaSecondary)
                }

                DemoOnlyButton(title: "Démo : ouvrir le lien reçu par SMS", action: onOpenSMSLink)
            }
            .padding(AFASpacing.screen)
        }
        .afaPushedScreen("Après l'appel")
    }

    private func bullet(_ icon: AFAIcon, _ text: LocalizedStringKey) -> some View {
        HStack(alignment: .top, spacing: 12) {
            AFAIconView(icon: icon)
                .foregroundStyle(AFAColor.accent)
            Text(text)
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

/// Bouton réservé à la démo (simule un événement hors de l'app, comme un SMS reçu).
/// Contour en pointillé pour qu'on ne le confonde pas avec l'interface réelle.
struct DemoOnlyButton: View {
    let title: LocalizedStringKey
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                AFAIconView(icon: .settings, size: 20)
                Text(title).afaFont(.status)
            }
            .foregroundStyle(AFAColor.textSecondary)
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity, minHeight: 48)
            .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(style: StrokeStyle(lineWidth: 1, dash: [4, 4])).foregroundStyle(AFAColor.textSecondary))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint(Text("Action de démonstration"))
    }
}

#Preview("Après l'appel") {
    NavigationStack {
        AfterCallView(onClose: {}, onOpenSMSLink: {})
    }
    .environment(AppModel())
}
