import SwiftUI

/// Détail d'un contrat : carte holographique en tête, puis Aperçu · Garanties · Bénéficiaires · Documents.
/// Garanties en langage simple. Contrat expiré en lecture seule. Lisible hors ligne, avec « mis à jour le… ».
struct ContractDetailView: View {
    let number: String
    @Environment(AppModel.self) private var model
    @Environment(\.locale) private var locale
    @State private var section: Section = .overview

    enum Section: String, CaseIterable, Identifiable {
        case overview, guarantees, beneficiaries, documents
        var id: String { rawValue }
        var title: LocalizedStringKey {
            switch self {
            case .overview: return "Aperçu"
            case .guarantees: return "Garanties"
            case .beneficiaries: return "Bénéficiaires"
            case .documents: return "Documents"
            }
        }
    }

    var body: some View {
        Group {
            if let contract = model.contract(number) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        HoloContractCard(contract: contract) {
                            copyToPasteboard(contract.number, model: model)
                        }
                        Text("Lisible hors ligne · mis à jour le \(AFAFormat.shortDate(contract.updatedAt, locale: locale)) à \(AFAFormat.time(contract.updatedAt))")
                            .afaFont(.secondary)
                            .foregroundStyle(AFAColor.textSecondary)

                        statusNotice(contract)

                        SegmentedTabs(selection: $section)

                        switch section {
                        case .overview: overview(contract)
                        case .guarantees: guarantees(contract)
                        case .beneficiaries: beneficiaries(contract)
                        case .documents: documents(contract)
                        }
                    }
                    .padding(AFASpacing.screen)
                    .padding(.bottom, AFATabBar.reservedHeight)
                }
            } else {
                MessageState(icon: .receiptLong, title: "Contrat introuvable",
                             message: "Ce contrat n'est plus dans votre espace.")
                    .padding(AFASpacing.screen)
            }
        }
        .afaPushedScreen("Mon contrat")
    }

    @ViewBuilder private func statusNotice(_ contract: Contract) -> some View {
        switch contract.status() {
        case .expired:
            notice(icon: .lock,
                   text: Text("Ce contrat a pris fin le \(AFAFormat.shortDate(contract.validUntil, locale: locale)). Il est en lecture seule. Les dossiers ouverts continuent."))
        case .expiringSoon:
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top, spacing: 10) {
                    AFAIconView(icon: .schedule).foregroundStyle(AFAColor.warnText)
                    Text("Ce contrat expire le **\(AFAFormat.shortDate(contract.validUntil, locale: locale))**. Votre conseiller peut le renouveler avec vous.")
                        .afaFont(.body)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Button("Renouveler mon contrat") {
                    model.open(.renewal(contract.number), in: model.selectedTab)
                }
                .buttonStyle(.afaSecondary)
            }
            .afaCard()
        case .active:
            EmptyView()
        }
    }

    private func notice(icon: AFAIcon, text: Text) -> some View {
        HStack(alignment: .top, spacing: 10) {
            AFAIconView(icon: icon).foregroundStyle(AFAColor.textSecondary)
            text
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AFAColor.surfaceMuted, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    // MARK: Aperçu

    private func overview(_ contract: Contract) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                InfoRow(label: "Produit", value: Text(LocalizedStringKey(contract.product)))
                AFADivider()
                InfoRow(label: "Période", value: Text("Du \(AFAFormat.shortDate(contract.since, locale: locale)) au \(AFAFormat.shortDate(contract.validUntil, locale: locale))"))
                AFADivider()
                InfoRow(label: "Où", value: territoryText(contract))
                AFADivider()
                InfoRow(label: "Bénéficiaires", value: Text("\(contract.beneficiaries.count) bénéficiaires"))
            }
            .afaCard()

            VStack(alignment: .leading, spacing: 12) {
                Text("Ce qui est couvert")
                    .afaFont(.sectionTitle)
                    .foregroundStyle(AFAColor.textPrimary)
                    .accessibilityAddTraits(.isHeader)
                ForEach(contract.guarantees.filter(\.isCovered)) { g in
                    HStack(alignment: .top, spacing: 10) {
                        AFAIconView(icon: .checkCircle, size: 22).foregroundStyle(AFAColor.statusActive)
                        Text(LocalizedStringKey(g.title))
                            .afaFont(.body)
                            .foregroundStyle(AFAColor.textPrimary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                Button("Voir toutes les garanties") { section = .guarantees }
                    .buttonStyle(.afaLink)
            }
            .afaCard()

            if !contract.isExpired {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Votre conseiller")
                        .afaFont(.sectionTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                        .accessibilityAddTraits(.isHeader)
                    Text("Une question sur ce contrat ? Votre conseiller répond au \(AFAFormat.isolated(contract.advisorPhone.display)).")
                        .afaFont(.body)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                    CallAssistanceButton(title: "Appeler mon conseiller", kind: .secondary, phone: contract.advisorPhone)
                }
                .afaCard()
            }
        }
    }

    private func territoryText(_ contract: Contract) -> Text {
        if contract.territories == [.morocco] { return Text("Au Maroc") }
        if contract.territories == [.abroad] { return Text("À l'étranger") }
        return Text("Au Maroc et à l'étranger")
    }

    // MARK: Garanties

    private func guarantees(_ contract: Contract) -> some View {
        VStack(spacing: AFASpacing.betweenCards) {
            ForEach(contract.guarantees) { g in
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        AFAIconView(icon: g.isCovered ? .checkCircle : .block, size: 20)
                            .foregroundStyle(g.isCovered ? AFAColor.statusActive : AFAColor.statusExpired)
                        Text(g.isCovered ? LocalizedStringKey("Couvert") : LocalizedStringKey("Pas couvert"))
                            .afaFont(.status)
                            .foregroundStyle(AFAColor.textSecondary)
                    }
                    Text(LocalizedStringKey(g.title))
                        .afaFont(.actionRow)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(LocalizedStringKey(g.summary))
                        .afaFont(.body)
                        .foregroundStyle(AFAColor.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .afaCard()
                .accessibilityElement(children: .combine)
            }
        }
    }

    // MARK: Bénéficiaires

    private func beneficiaries(_ contract: Contract) -> some View {
        VStack(spacing: 0) {
            ForEach(Array(contract.beneficiaries.enumerated()), id: \.element.id) { index, b in
                if index > 0 { AFADivider().padding(.horizontal, 20) }
                HStack(spacing: 16) {
                    ZStack {
                        Circle().fill(AFAColor.surfaceMuted)
                        AFAIconView(icon: .person).foregroundStyle(AFAColor.textPrimary)
                    }
                    .frame(width: 48, height: 48)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(verbatim: b.fullName)
                            .afaFont(.actionRow)
                            .foregroundStyle(AFAColor.textPrimary)
                        Text(LocalizedStringKey(b.relation))
                            .afaFont(.secondary)
                            .foregroundStyle(AFAColor.textSecondary)
                    }
                    Spacer()
                }
                .padding(.horizontal, 20)
                .frame(minHeight: 72)
                .accessibilityElement(children: .combine)
            }
        }
        .padding(.vertical, 4)
        .afaCard(padding: 0)
    }

    // MARK: Documents

    private func documents(_ contract: Contract) -> some View {
        ActionList(items: contract.documents.map { doc in
            ActionItem(icon: .description, title: LocalizedStringKey(doc.title),
                       subtitle: model.isOffline ? LocalizedStringKey("Disponible avec le réseau") : LocalizedStringKey("PDF")) {
                if model.isOffline {
                    model.showToast(.info, "Vous êtes hors ligne. **Le document s'ouvrira avec le réseau.**")
                } else {
                    model.showToast(.info, "Démo : **pas de fichier joint** à ce document.")
                }
            }
        })
    }
}

extension ContractDetailView.Section: SegmentTitled {
    var segmentTitle: LocalizedStringKey { title }
}

#Preview("Détail · Auto") {
    NavigationStack { ContractDetailView(number: "AUTO-2026-0481") }
        .environment({ let m = AppModel(); m.contracts = .loaded(DemoData.contracts(for: .youssef)); return m }())
}

#Preview("Détail · expiré") {
    NavigationStack { ContractDetailView(number: "VOY-2025-0874") }
        .environment({ let m = AppModel(); m.contracts = .loaded(DemoData.contracts(for: .youssef)); return m }())
}
