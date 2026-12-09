import SwiftUI

/// Bloc « En cours » : statut et heure d'arrivée estimée, bouton « Suivre ».
/// Dépannage : jamais d'étapes, seulement l'heure (règle 4). Dossier sinistre : garde son étape.
/// Pas de compte à rebours : on affiche une heure, que VoiceOver lit une fois.
struct InProgressBlock: View {
    enum Kind {
        case assistance(AssistanceRequest)
        case claim(ClaimFile)
    }

    let kind: Kind
    var onFollow: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                ZStack {
                    Circle().fill(AFAColor.surfaceMuted)
                    AFAIconView(icon: icon)
                        .foregroundStyle(AFAColor.accent)
                }
                .frame(width: 48, height: 48)

                VStack(alignment: .leading, spacing: 2) {
                    statusLine
                    Text(title)
                        .afaFont(.sectionTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            detail
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)

            Button(action: onFollow) {
                AFAButtonLabel(followTitle, icon: nil)
            }
            .buttonStyle(.afaSecondary)
        }
        .afaCard()
        .accessibilityElement(children: .contain)
    }

    private var icon: AFAIcon {
        switch kind {
        case .assistance(let r):
            if case .done = r.state { return .checkCircle }
            return .localShipping
        case .claim: return .description
        }
    }

    private var title: LocalizedStringKey {
        switch kind {
        case .assistance(let r): return LocalizedStringKey(r.kind)
        case .claim(let c): return LocalizedStringKey(c.event.title)
        }
    }

    private var followTitle: LocalizedStringKey {
        switch kind {
        case .assistance(let r):
            if case .done = r.state { return "Voir le détail" }
            return "Suivre"
        case .claim: return "Suivre mon dossier"
        }
    }

    @ViewBuilder private var statusLine: some View {
        switch kind {
        case .assistance(let r):
            if case .done = r.state {
                badge("Terminé", color: AFAColor.statusActive)
            } else {
                badge("En cours", color: AFAColor.accent)
            }
        case .claim:
            badge("Dossier en cours", color: AFAColor.accent)
        }
    }

    private func badge(_ text: LocalizedStringKey, color: Color) -> some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text(text).afaFont(.status).foregroundStyle(AFAColor.textSecondary)
        }
    }

    @ViewBuilder private var detail: some View {
        switch kind {
        case .assistance(let r):
            if case .done(let at) = r.state {
                Text("L'intervention est terminée depuis \(AFAFormat.time(at)).")
            } else {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Arrivée estimée vers **\(AFAFormat.time(r.estimatedArrival))**")
                    Text("Délai moyen, peut varier")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                }
            }
        case .claim(let c):
            VStack(alignment: .leading, spacing: 4) {
                if case .inProgress(let step, let total) = c.state {
                    Text("Étape \(step) sur \(total)")
                }
                if let delay = c.delay {
                    Text(LocalizedStringKey(delay))
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                }
            }
        }
    }
}

#Preview("Bloc En cours") {
    ScrollView {
        VStack(spacing: 16) {
            InProgressBlock(kind: .assistance(DemoData.assistanceInProgress)) {}
            InProgressBlock(kind: .assistance(DemoData.pastAssistance)) {}
            InProgressBlock(kind: .claim(DemoData.claimInProgress)) {}
        }
        .padding(20)
    }
    .background(AFAColor.background)
}
