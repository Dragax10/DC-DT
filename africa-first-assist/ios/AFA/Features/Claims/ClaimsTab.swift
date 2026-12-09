import SwiftUI

/// Onglet Sinistres (UF3) : En cours / Historique, recherche par référence,
/// historique vide, et « Déclarer un sinistre ».
struct ClaimsTab: View {
    @Environment(AppModel.self) private var model
    @State private var scrolled = false
    @State private var query = ""
    @State private var search: SearchState = .idle
    @FocusState private var searchFocused: Bool

    enum SearchState: Equatable { case idle, searching, notFound(String) }

    var body: some View {
        @Bindable var model = model
        TabStack(path: $model.claimsPath) {
            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Mes sinistres",
                    showsUnreadNews: model.hasUnreadNews,
                    showsDivider: scrolled,
                    onProfile: { model.claimsPath.append(.profile) },
                    onNews: { model.claimsPath.append(.news) },
                    onHelp: { model.selectedTab = .help }
                )
                ScreenScroll(onScrollOffsetChange: { scrolled = $0 }) { content }
                    .refreshable { await model.loadClaims() }
            }
            .background(AFAColor.background.ignoresSafeArea())
        }
    }

    @ViewBuilder private var content: some View {
        @Bindable var model = model
        if model.isOffline {
            OfflineBanner(updatedAt: model.lastSync).padding(.bottom, 20)
        }

        Button { model.startDeclaration() } label: {
            AFAButtonLabel("Déclarer un sinistre", icon: .editNote)
        }
        .buttonStyle(.afaPrimary)
        .padding(.bottom, 20)

        searchField
            .padding(.bottom, 24)

        SegmentedTabs(selection: $model.claimsSegment)
            .padding(.bottom, 20)

        switch model.claims {
        case .idle, .loading:
            LoadingCards(count: 2, height: 140)
        case .failed(let error):
            ErrorState(error: error, onRetry: { Task { await model.loadClaims() } },
                       onCall: { model.isSOSSheetPresented = true })
        case .loaded:
            if model.claimsSegment == .inProgress { inProgress } else { history }
        }
    }

    private var searchField: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Retrouver un dossier")
                .afaFont(.status)
                .foregroundStyle(AFAColor.textSecondary)
            HStack(spacing: 8) {
                AFAIconView(icon: .search).foregroundStyle(AFAColor.textSecondary)
                TextField(text: $query) { Text("Référence, par exemple SIN-2026-12-0129") }
                    .textInputAutocapitalization(.characters)
                    .autocorrectionDisabled()
                    .submitLabel(.search)
                    .focused($searchFocused)
                    .afaFont(.body)
                    .onSubmit { Task { await runSearch() } }
                if search == .searching { ProgressView() }
            }
            .padding(.horizontal, 16)
            .frame(minHeight: 52)
            .background(AFAColor.surface, in: Capsule())
            .overlay(Capsule().strokeBorder(searchFocused ? AFAColor.accent : AFAColor.divider, lineWidth: searchFocused ? 2 : 1))

            if case .notFound(let ref) = search {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Aucun dossier ne correspond à « \(ref) »")
                        .afaFont(.bodyStrong)
                        .foregroundStyle(AFAColor.textPrimary)
                    Text("Vérifiez la référence : elle commence par SIN- et figure dans le SMS de confirmation.")
                        .afaFont(.body)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                    HStack(spacing: 12) {
                        Button("Voir mon historique") {
                            search = .idle
                            model.claimsSegment = .history
                        }
                        .buttonStyle(.afaLink)
                        Spacer()
                    }
                    CallAssistanceButton(kind: .secondary)
                }
                .afaCard()
            }
        }
    }

    @ViewBuilder private var inProgress: some View {
        let open = model.openClaims
        if model.assistance == nil && open.isEmpty {
            MessageState(icon: .assignment, title: "Aucun dossier en cours",
                         message: "Quand vous déclarez un sinistre ou appelez l'assistance, le suivi apparaît ici.")
        } else {
            VStack(spacing: AFASpacing.betweenCards) {
                if let request = model.assistance {
                    InProgressBlock(kind: .assistance(request)) {
                        model.claimsPath.append(.assistanceDetail(request.reference))
                    }
                }
                ForEach(open) { claim in
                    InProgressBlock(kind: .claim(claim)) {
                        model.claimsPath.append(.claimDetail(claim.reference))
                    }
                }
            }
        }
    }

    @ViewBuilder private var history: some View {
        let closed = model.closedClaims
        if closed.isEmpty && model.pastAssistance.isEmpty {
            MessageState(icon: .history, title: "Aucun dossier pour l'instant",
                         message: "Vos dossiers terminés apparaîtront ici.",
                         primary: (title: "Déclarer un sinistre", action: { model.startDeclaration() }))
        } else {
            VStack(spacing: AFASpacing.betweenCards) {
                ForEach(closed) { claim in
                    ClaimSummaryCard(claim: claim) {
                        model.claimsPath.append(.claimDetail(claim.reference))
                    }
                }
                ForEach(model.pastAssistance) { request in
                    AssistanceSummaryCard(request: request) {
                        model.claimsPath.append(.assistanceDetail(request.reference))
                    }
                }
            }
        }
    }

    private func runSearch() async {
        let ref = query.trimmingCharacters(in: .whitespaces)
        guard !ref.isEmpty else { return }
        searchFocused = false
        search = .searching
        let found = try? await model.services.claims.find(reference: ref, in: model.claims.value ?? [])
        if let found {
            search = .idle
            query = ""
            model.claimsPath.append(.claimDetail(found.reference))
        } else {
            search = .notFound(ref.uppercased())
        }
    }
}

extension ClaimsSegment: Identifiable, SegmentTitled {
    var id: String { rawValue }
    var segmentTitle: LocalizedStringKey { LocalizedStringKey(title) }
}

/// Carte d'un dossier clos ou en cours, pour les listes.
struct ClaimSummaryCard: View {
    let claim: ClaimFile
    var action: () -> Void
    @Environment(\.locale) private var locale

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                if let illustration = claim.event.illustration {
                    Image(illustration).resizable().scaledToFit()
                        .frame(width: 56, height: 56)
                        .accessibilityHidden(true)
                }
                VStack(alignment: .leading, spacing: 6) {
                    ClaimStateBadge(state: claim.state)
                    Text(LocalizedStringKey(claim.event.title))
                        .afaFont(.cardTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                    Text("Pour \(claim.beneficiaryName) · \(AFAFormat.shortDate(claim.declaredAt, locale: locale))")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                    Text(verbatim: claim.reference)
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                        .environment(\.layoutDirection, .leftToRight)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                AFAIconView(icon: .chevronRight).foregroundStyle(AFAColor.textSecondary)
            }
            .afaCard()
        }
        .buttonStyle(CardPressStyle())
        .accessibilityElement(children: .combine)
    }
}

struct AssistanceSummaryCard: View {
    let request: AssistanceRequest
    var action: () -> Void
    @Environment(\.locale) private var locale

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image("Icone3D-depannage").resizable().scaledToFit()
                    .frame(width: 56, height: 56)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 6) {
                        Circle().fill(AFAColor.statusActive).frame(width: 8, height: 8)
                        Text("Terminé").afaFont(.status).foregroundStyle(AFAColor.textPrimary)
                    }
                    Text(LocalizedStringKey(request.kind))
                        .afaFont(.cardTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                    Text(verbatim: AFAFormat.shortDate(request.createdAt, locale: locale))
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                AFAIconView(icon: .chevronRight).foregroundStyle(AFAColor.textSecondary)
            }
            .afaCard()
        }
        .buttonStyle(CardPressStyle())
        .accessibilityElement(children: .combine)
    }
}

/// Statut d'un dossier en toutes lettres. Refus en gris, jamais en rouge.
struct ClaimStateBadge: View {
    let state: ClaimState

    var body: some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text(title).afaFont(.status).foregroundStyle(AFAColor.textPrimary)
        }
    }

    private var title: LocalizedStringKey {
        switch state {
        case .inProgress: return "En cours"
        case .reimbursed: return "Remboursé"
        case .refused: return "Non pris en charge"
        }
    }

    private var color: Color {
        switch state {
        case .inProgress: return AFAColor.accent
        case .reimbursed: return AFAColor.statusActive
        case .refused: return AFAColor.statusExpired
        }
    }
}

#Preview("Sinistres · en cours") {
    RootView().environment({ let m = AppModel(scenario: .fatimaFollows); m.selectedTab = .claims; return m }())
}

#Preview("Sinistres · historique vide") {
    RootView().environment({
        let m = AppModel(scenario: .noContract)
        m.selectedTab = .claims
        m.claimsSegment = .history
        return m
    }())
}
