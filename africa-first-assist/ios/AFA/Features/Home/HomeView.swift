import SwiftUI

/// Accueil : en-tête blanc fixe, contenu qui défile, barre fixe.
/// Ordre : toaster (s'il y a une alerte), bloc « En cours », Mes contrats, Plus d'actions, Nouveautés.
/// Appui long sur le titre « Accueil » : menu de démo caché.
struct HomeView: View {
    @Environment(AppModel.self) private var model
    @State private var scrolled = false

    var body: some View {
        @Bindable var model = model
        TabStack(path: $model.homePath) {
            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Accueil",
                    showsUnreadNews: model.hasUnreadNews,
                    showsDivider: scrolled,
                    onProfile: { model.homePath.append(.profile) },
                    onNews: { model.homePath.append(.news) },
                    onHelp: { model.selectedTab = .help },
                    onTitleLongPress: { model.isDemoMenuPresented = true }
                )
                ScreenScroll(onScrollOffsetChange: { scrolled = $0 }) {
                    content
                }
                .refreshable { await model.reloadAll() }
            }
            .background(AFAColor.background.ignoresSafeArea())
        }
    }

    @ViewBuilder private var content: some View {
        if model.isOffline {
            OfflineBanner(updatedAt: model.lastSync)
                .padding(.bottom, 20)
        }

        if let contract = model.contractNeedingRenewal, model.config.showRenewalToast, !model.renewalToastDismissed,
           case .expiringSoon(let days) = contract.status() {
            AFAToast(kind: .urgent, message: renewalMessage(contract, days: days), onClose: {
                withAnimation { model.renewalToastDismissed = true }
            }, onTap: {
                model.homePath.append(.renewal(contract.number))
            })
            .accessibilityHint(Text("Ouvre le renouvellement"))
            .padding(.bottom, 20)
        }

        if let request = model.assistance {
            InProgressBlock(kind: .assistance(request)) {
                model.homePath.append(.assistanceDetail(request.reference))
            }
            .padding(.bottom, AFASpacing.betweenSections)
        } else if let claim = model.openClaims.first {
            InProgressBlock(kind: .claim(claim)) {
                model.homePath.append(.claimDetail(claim.reference))
            }
            .padding(.bottom, AFASpacing.betweenSections)
        }

        contractsSection
            .padding(.bottom, AFASpacing.betweenSections)

        SectionHeader(title: "Plus d'actions")
            .padding(.bottom, 8)
        ActionList(items: [
            ActionItem(icon: .add, title: "Ajouter un contrat") { model.homePath.append(.addContract) },
            ActionItem(icon: .history, title: "Historique des sinistres") { model.showClaimsHistory() },
            ActionItem(icon: .editNote, title: "Déclarer un sinistre") { model.startDeclaration() },
        ])
        .padding(.bottom, AFASpacing.betweenSections)

        newsSection
    }

    private func renewalMessage(_ contract: Contract, days: Int) -> LocalizedStringKey {
        switch contract.kind {
        case .voyage: return "Votre contrat Voyage **expire dans \(days) jours.**"
        case .auto: return "Votre contrat Auto **expire dans \(days) jours.**"
        case .sante: return "Votre contrat Santé **expire dans \(days) jours.**"
        }
    }

    @ViewBuilder private var contractsSection: some View {
        SectionHeader(title: "Mes contrats", linkTitle: "DÉCLARER UN SINISTRE") {
            model.startDeclaration()
        }
        .padding(.bottom, 8)

        switch model.contracts {
        case .idle, .loading:
            LoadingCards()
        case .failed(let error):
            ErrorState(error: error, onRetry: { Task { await model.loadContracts() } })
        case .loaded:
            if model.activeContracts.isEmpty {
                MessageState(
                    icon: .receiptLong,
                    title: "Aucun contrat actif",
                    message: "Rattachez un contrat avec son numéro. Le SOS reste disponible à tout moment.",
                    primary: (title: "Ajouter un contrat", action: { model.homePath.append(.addContract) })
                )
            } else {
                VStack(spacing: AFASpacing.betweenCards) {
                    ForEach(model.activeContracts) { contract in
                        ContractCard(contract: contract) {
                            model.homePath.append(.contractDetail(contract.number))
                        }
                    }
                }
            }
        }
    }

    @ViewBuilder private var newsSection: some View {
        SectionHeader(title: "Nouveautés", linkTitle: "TOUT VOIR") {
            model.homePath.append(.news)
        }
        .padding(.bottom, 8)
        switch model.news {
        case .idle, .loading:
            LoadingCards(count: 1, height: 280)
        case .failed:
            EmptyView()
        case .loaded(let items):
            VStack(spacing: AFASpacing.betweenCards) {
                ForEach(items.prefix(2)) { item in
                    NewsCard(item: item) { model.homePath.append(.news) }
                }
            }
        }
    }
}

#Preview("Accueil · Youssef") {
    RootView().environment(AppModel(scenario: .youssefSOS))
}

#Preview("Accueil · alerte de renouvellement") {
    RootView().environment(AppModel(scenario: .hassanContracts))
        .environment(\.locale, Locale(identifier: "fr_MA"))
}

#Preview("Accueil · hors ligne") {
    RootView().environment(AppModel(scenario: .offline))
}

#Preview("Accueil · aucun contrat") {
    RootView().environment(AppModel(scenario: .noContract))
}

#Preview("Accueil · arabe, sombre") {
    RootView().environment(AppModel(scenario: .youssefSOS))
        .environment(\.locale, Locale(identifier: "ar_MA"))
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.dark)
}
