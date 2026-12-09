import SwiftUI

/// Point et statut en toutes lettres : la couleur n'est jamais le seul indicateur.
struct StatusBadge: View {
    let status: ContractStatus

    var body: some View {
        switch status {
        case .active:
            label("Actif", dot: AFAColor.statusActive, text: AFAColor.textPrimary)
        case .expiringSoon:
            label("Expire bientôt", dot: AFAColor.warnText, text: AFAColor.warnText)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(AFAColor.warnBackground, in: Capsule())
        case .expired:
            label("Expiré", dot: AFAColor.statusExpired, text: AFAColor.textSecondary)
        }
    }

    private func label(_ title: LocalizedStringKey, dot: Color, text: Color) -> some View {
        HStack(spacing: 6) {
            Circle().fill(dot).frame(width: 8, height: 8)
            Text(title).afaFont(.status).foregroundStyle(text)
        }
    }
}

extension ContractStatus {
    /// Texte lu par VoiceOver.
    var spokenTitle: LocalizedStringKey {
        switch self {
        case .active: return "actif"
        case .expiringSoon: return "expire bientôt"
        case .expired: return "expiré"
        }
    }
}

#Preview("Statuts") {
    VStack(alignment: .leading, spacing: 16) {
        StatusBadge(status: .active)
        StatusBadge(status: .expiringSoon(days: 22))
        StatusBadge(status: .expired)
    }
    .padding(20)
}
