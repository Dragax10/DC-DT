import SwiftUI

/// Onglet Contrats : liste de cartes Lemonade. Cas un contrat, plusieurs, aucun actif.
struct ContractsTab: View {
    @Environment(AppModel.self) private var model
    @State private var scrolled = false

    var body: some View {
        @Bindable var model = model
        TabStack(path: $model.contractsPath) {
            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Mes contrats",
                    showsUnreadNews: model.hasUnreadNews,
                    showsDivider: scrolled,
                    onProfile: { model.contractsPath.append(.profile) },
                    onNews: { model.contractsPath.append(.news) },
                    onHelp: { model.selectedTab = .help }
                )
                ScreenScroll(onScrollOffsetChange: { scrolled = $0 }) { content }
                    .refreshable { await model.loadContracts() }
            }
            .background(AFAColor.background.ignoresSafeArea())
        }
    }

    @ViewBuilder private var content: some View {
        if model.isOffline {
            OfflineBanner(updatedAt: model.lastSync).padding(.bottom, 20)
        }
        switch model.contracts {
        case .idle, .loading:
            LoadingCards(count: 3)
        case .failed(let error):
            ErrorState(error: error, onRetry: { Task { await model.loadContracts() } })
        case .loaded(let contracts):
            let active = contracts.filter { !$0.isExpired }
            let expired = contracts.filter(\.isExpired)

            if active.isEmpty {
                MessageState(
                    icon: .receiptLong,
                    title: "Aucun contrat actif",
                    message: "Vos contrats expirés restent lisibles ci-dessous. Pour en rattacher un autre, saisissez son numéro.",
                    primary: (title: "Ajouter un contrat", action: { model.contractsPath.append(.addContract) })
                )
                .padding(.bottom, AFASpacing.betweenSections)
            } else {
                VStack(spacing: AFASpacing.betweenCards) {
                    ForEach(active) { card($0) }
                }
                .padding(.bottom, AFASpacing.betweenSections)
            }

            if !expired.isEmpty {
                SectionHeader(title: "Contrats expirés").padding(.bottom, 8)
                VStack(spacing: AFASpacing.betweenCards) {
                    ForEach(expired) { card($0) }
                }
                .padding(.bottom, AFASpacing.betweenSections)
            }

            if !active.isEmpty {
                ActionList(items: [
                    ActionItem(icon: .add, title: "Ajouter un contrat",
                               subtitle: "Rattachez un contrat existant avec son numéro") {
                        model.contractsPath.append(.addContract)
                    },
                ])
            }
        }
    }

    private func card(_ contract: Contract) -> some View {
        ContractCard(contract: contract) {
            model.contractsPath.append(.contractDetail(contract.number))
        }
    }
}

#Preview("Contrats · plusieurs") {
    RootView().environment({ let m = AppModel(); m.selectedTab = .contracts; return m }())
}

#Preview("Contrats · aucun actif") {
    RootView().environment({ let m = AppModel(scenario: .noContract); m.selectedTab = .contracts; return m }())
}
