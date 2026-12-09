import SwiftUI

/// Renouvellement (C03) : « Appeler mon conseiller ». On ne vend rien dans l'application.
struct RenewalView: View {
    let number: String
    @Environment(AppModel.self) private var model
    @Environment(\.locale) private var locale

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if let contract = model.contract(number) {
                    ContractCard(contract: contract) {
                        model.open(.contractDetail(contract.number), in: model.selectedTab)
                    }
                    Text("Renouveler votre contrat")
                        .afaFont(.screenTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                        .accessibilityAddTraits(.isHeader)
                    Text("Votre contrat prend fin le **\(AFAFormat.shortDate(contract.validUntil, locale: locale))**. Votre conseiller vérifie avec vous ce qui doit être couvert, puis le renouvelle.")
                        .afaFont(.body)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Votre conseiller")
                            .afaFont(.secondary)
                            .foregroundStyle(AFAColor.textSecondary)
                        Text(verbatim: contract.advisorPhone.display)
                            .afaFont(.sectionTitle)
                            .foregroundStyle(AFAColor.textPrimary)
                            .environment(\.layoutDirection, .leftToRight)
                    }
                    .accessibilityElement(children: .combine)
                    CallAssistanceButton(title: "Appeler mon conseiller", kind: .primary, phone: contract.advisorPhone)
                    Text("[Exemple] Du lundi au vendredi. Horaires à confirmer par AFA.")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                }
            }
            .padding(AFASpacing.screen)
            .padding(.bottom, AFATabBar.reservedHeight)
        }
        .afaPushedScreen("Renouvellement")
    }
}

#Preview("Renouvellement") {
    NavigationStack { RenewalView(number: "VOY-2026-1127") }
        .environment({ let m = AppModel(); m.contracts = .loaded(DemoData.contracts(for: .youssef)); return m }())
}
