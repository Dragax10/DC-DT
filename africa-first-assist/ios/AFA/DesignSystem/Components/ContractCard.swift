import SwiftUI

/// Carte contrat Lemonade : statut en toutes lettres et n° de contrat, produit (jamais tronqué),
/// validité puis bénéficiaires sur deux lignes, chevron. Toute la carte est cliquable
/// et VoiceOver la lit comme un seul élément.
struct ContractCard: View {
    let contract: Contract
    var action: () -> Void

    @Environment(\.locale) private var locale
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 8) {
                    topRow
                    Text(LocalizedStringKey(contract.product))
                        .afaFont(.cardTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.top, 2)
                    VStack(alignment: .leading, spacing: 2) {
                        validityText
                        Text("\(contract.beneficiaries.count) bénéficiaires")
                    }
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                AFAIconView(icon: .chevronRight)
                    .foregroundStyle(AFAColor.textSecondary)
            }
            .afaCard()
            .contentShape(RoundedRectangle(cornerRadius: AFARadius.card))
        }
        .buttonStyle(CardPressStyle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityText)
        .accessibilityHint(Text("Ouvre le détail du contrat"))
        .accessibilityAddTraits(.isButton)
    }

    @ViewBuilder private var topRow: some View {
        let number = Text("N° \(AFAFormat.isolated(contract.number))")
            .afaFont(.secondary)
            .foregroundStyle(AFAColor.textSecondary)
        if typeSize.isAccessibilitySize {
            VStack(alignment: .leading, spacing: 6) {
                StatusBadge(status: contract.status())
                number
            }
        } else {
            HStack {
                StatusBadge(status: contract.status())
                Spacer(minLength: 8)
                number
            }
        }
    }

    @ViewBuilder private var validityText: some View {
        if contract.isExpired {
            Text("A pris fin le \(AFAFormat.shortDate(contract.validUntil, locale: locale))")
        } else {
            Text("Valable jusqu'au \(AFAFormat.shortDate(contract.validUntil, locale: locale))")
        }
    }

    private var accessibilityText: Text {
        let product = Text(LocalizedStringKey(contract.product))
        let date = AFAFormat.longDate(contract.validUntil, locale: locale)
        let validity = contract.isExpired
            ? Text("a pris fin le \(date)")
            : Text("valable jusqu'au \(date)")
        return product + Text(verbatim: ", ") + Text(contract.status().spokenTitle) + Text(verbatim: ", ")
            + validity + Text(verbatim: ", ") + Text("\(contract.beneficiaries.count) bénéficiaires")
    }
}

/// Retour visuel discret à l'appui sur une carte.
struct CardPressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.985 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview("Carte contrat · statuts") {
    ScrollView {
        VStack(spacing: AFASpacing.betweenCards) {
            ContractCard(contract: DemoData.auto) {}
            ContractCard(contract: DemoData.travel) {}
            ContractCard(contract: DemoData.expiredTravel) {}
            ContractCard(contract: DemoData.attachableContracts["SAN-2026-0093"]!) {}
        }
        .padding(20)
    }
    .background(AFAColor.background)
}

#Preview("Carte contrat · AX3") {
    ContractCard(contract: DemoData.travel) {}
        .padding(20)
        .background(AFAColor.background)
        .dynamicTypeSize(.accessibility3)
}
