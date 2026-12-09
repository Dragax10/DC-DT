import SwiftUI

/// Ligne d'action : icône dans un cercle gris de 48 pt, libellé, chevron, hauteur 80.
struct ActionRow: View {
    let icon: AFAIcon
    let title: LocalizedStringKey
    var subtitle: LocalizedStringKey?
    var isSuggestion = false
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                ZStack {
                    Circle().fill(AFAColor.surfaceMuted)
                    AFAIconView(icon: icon)
                        .foregroundStyle(AFAColor.textPrimary)
                }
                .frame(width: 48, height: 48)

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 6) {
                        Text(title)
                            .afaFont(.actionRow)
                            .foregroundStyle(AFAColor.textPrimary)
                        if isSuggestion { SparkleMark() }
                    }
                    if let subtitle {
                        Text(subtitle)
                            .afaFont(.secondary)
                            .foregroundStyle(AFAColor.textSecondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                AFAIconView(icon: .chevronRight)
                    .foregroundStyle(AFAColor.textSecondary)
            }
            .padding(.horizontal, 20)
            .frame(minHeight: 80)
            .contentShape(Rectangle())
        }
        .buttonStyle(RowPressStyle())
        .accessibilityValue(isSuggestion ? Text("Suggestion") : Text(verbatim: ""))
    }
}

/// Une entrée de liste d'actions.
struct ActionItem: Identifiable {
    let id = UUID()
    let icon: AFAIcon
    let title: LocalizedStringKey
    var subtitle: LocalizedStringKey?
    var isSuggestion = false
    let action: () -> Void
}

/// Liste de lignes d'action dans une carte blanche, avec des filets entre les lignes.
struct ActionList: View {
    let items: [ActionItem]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                if index > 0 {
                    Rectangle()
                        .fill(AFAColor.divider)
                        .frame(height: 1)
                        .padding(.horizontal, 20)
                }
                ActionRow(icon: item.icon, title: item.title, subtitle: item.subtitle,
                          isSuggestion: item.isSuggestion, action: item.action)
            }
        }
        .padding(.vertical, 4)
        .afaCard(padding: 0)
    }
}

struct RowPressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? AFAColor.surfaceMuted.opacity(0.6) : Color.clear)
    }
}

/// Icône étincelle : marque les suggestions (règle 5).
struct SparkleMark: View {
    var body: some View {
        AFAIconView(icon: .autoAwesome, size: 18)
            .foregroundStyle(AFAColor.accent)
            .accessibilityHidden(true)
    }
}

#Preview("Lignes d'action") {
    ScrollView {
        ActionList(items: [
            ActionItem(icon: .add, title: "Ajouter un contrat") {},
            ActionItem(icon: .history, title: "Historique des sinistres") {},
            ActionItem(icon: .editNote, title: "Déclarer un sinistre") {},
            ActionItem(icon: .flight, title: "Préparer mon voyage", subtitle: "Votre contrat Voyage couvre l'étranger", isSuggestion: true) {},
        ])
        .padding(20)
    }
    .background(AFAColor.background)
}
