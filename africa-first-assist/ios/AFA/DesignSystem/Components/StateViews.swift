import SwiftUI

/// Chargement : cartes squelettes, annoncées à VoiceOver.
struct LoadingCards: View {
    var count = 2
    var height: CGFloat = 150
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var pulse = false

    var body: some View {
        VStack(spacing: AFASpacing.betweenCards) {
            ForEach(0..<count, id: \.self) { _ in
                VStack(alignment: .leading, spacing: 12) {
                    RoundedRectangle(cornerRadius: 6).fill(AFAColor.surfaceMuted).frame(width: 120, height: 14)
                    RoundedRectangle(cornerRadius: 6).fill(AFAColor.surfaceMuted).frame(width: 200, height: 22)
                    RoundedRectangle(cornerRadius: 6).fill(AFAColor.surfaceMuted).frame(width: 160, height: 14)
                }
                .frame(maxWidth: .infinity, minHeight: height - 40, alignment: .leading)
                .afaCard()
                .opacity(pulse ? 0.55 : 1)
            }
        }
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 0.9).repeatForever()) { pulse = true }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("Chargement"))
    }
}

/// État vide ou message : illustration 3D facultative, titre, texte, actions.
struct MessageState: View {
    var icon: AFAIcon?
    var illustration: String?
    let title: LocalizedStringKey
    var message: LocalizedStringKey?
    var primary: (title: LocalizedStringKey, action: () -> Void)?
    var secondary: (title: LocalizedStringKey, action: () -> Void)?

    var body: some View {
        VStack(spacing: 16) {
            if let illustration {
                Image(illustration)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 112, height: 112)
                    .accessibilityHidden(true)
            } else if let icon {
                ZStack {
                    Circle().fill(AFAColor.surfaceMuted)
                    AFAIconView(icon: icon, size: 28)
                        .foregroundStyle(AFAColor.textPrimary)
                }
                .frame(width: 64, height: 64)
            }
            Text(title)
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            if let message {
                Text(message)
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textSecondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let primary {
                Button(action: primary.action) { Text(primary.title) }
                    .buttonStyle(.afaPrimary)
                    .padding(.top, 4)
            }
            if let secondary {
                Button(action: secondary.action) { Text(secondary.title) }
                    .buttonStyle(.afaSecondary)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(AFAColor.surface, in: RoundedRectangle(cornerRadius: AFARadius.card, style: .continuous))
        .afaCardShadow()
    }
}

/// Erreur : ce qui s'est passé et comment s'en sortir. Jamais en rouge.
struct ErrorState: View {
    let error: ServiceError
    var onRetry: () -> Void
    var onCall: (() -> Void)?

    var body: some View {
        MessageState(
            icon: error == .offline ? .wifiOff : .refresh,
            title: error == .offline ? "Vous êtes hors ligne" : "Le chargement n'a pas abouti",
            message: error == .offline
                ? "Vérifiez votre connexion. L'appel à l'assistance marche sans internet."
                : "Vos données n'ont pas pu être chargées. Réessayez dans un instant.",
            primary: ("Réessayer", onRetry),
            secondary: onCall.map { (title: LocalizedStringKey("Appeler l'assistance"), action: $0) }
        )
    }
}

#Preview("États") {
    ScrollView {
        VStack(spacing: 24) {
            LoadingCards()
            MessageState(icon: .history, title: "Aucun dossier pour l'instant",
                         message: "Vos déclarations apparaîtront ici.",
                         primary: ("Déclarer un sinistre", {}))
            ErrorState(error: .server, onRetry: {}, onCall: {})
            ErrorState(error: .offline, onRetry: {})
        }
        .padding(20)
    }
    .background(AFAColor.background)
}
