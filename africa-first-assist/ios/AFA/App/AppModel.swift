import Foundation
import Observation

/// État de chargement d'un écran : chaque écran prévoit chargement, vide, erreur et hors ligne.
enum Loadable<Value> {
    case idle
    case loading
    case loaded(Value)
    case failed(ServiceError)

    var value: Value? {
        if case .loaded(let v) = self { return v }
        return nil
    }

    var isLoading: Bool {
        switch self {
        case .idle, .loading: return true
        default: return false
        }
    }
}

enum AppTab: String, CaseIterable, Hashable, Sendable {
    case home, contracts, claims, help
}

enum ThemePreference: String, CaseIterable, Identifiable, Sendable {
    case system, light, dark
    var id: String { rawValue }
    var title: String {
        switch self {
        case .system: return "Système"
        case .light: return "Clair"
        case .dark: return "Sombre"
        }
    }
}

/// Types de notification (standards 3.4). Les critiques ne peuvent pas être coupées.
enum NotificationKind: String, CaseIterable, Identifiable, Sendable {
    case urgent, claim, location, renewal, guidance, personal
    var id: String { rawValue }
    var isCritical: Bool { self == .urgent }
    var title: String {
        switch self {
        case .urgent: return "Urgence et prestation"
        case .claim: return "Mes dossiers"
        case .location: return "Partage de position"
        case .renewal: return "Renouvellement"
        case .guidance: return "Conseils et nouveautés"
        case .personal: return "Messages personnels"
        }
    }
    var detail: String {
        switch self {
        case .urgent: return "Prestataire en route, arrivé. Toujours envoyées, avec un SMS de secours."
        case .claim: return "Dossier reçu, pièce demandée, remboursement."
        case .location: return "Seulement pendant une prestation en cours."
        case .renewal: return "Un contrat qui expire bientôt. Deux rappels au plus."
        case .guidance: return "Conseils avant un voyage, nouveautés AFA."
        case .personal: return "Par exemple un message d'anniversaire. Jamais pendant un dossier en cours."
        }
    }
}

/// Routes de navigation. Une pile par onglet, sans dépendance à SwiftUI.
enum Route: Hashable, Sendable {
    case contractDetail(String)
    case addContract
    case renewal(String)
    case claimDetail(String)
    case assistanceDetail(String)
    case news
    case profile
}

/// Onglets internes de l'écran Sinistres.
enum ClaimsSegment: String, CaseIterable, Hashable, Sendable {
    case inProgress, history
    var title: String { self == .inProgress ? "En cours" : "Historique" }
}

/// Toaster affiché en haut de l'écran.
struct ToastMessage: Identifiable, Hashable, Sendable {
    enum Kind: Hashable, Sendable { case info, urgent }
    let id = UUID()
    let kind: Kind
    /// Clé de traduction ; les mots clés sont en gras Markdown (**…**).
    let message: String
}

/// Ce que montre la couche SOS.
enum SOSDestination: Hashable, Sendable, Identifiable {
    case afterCall
    case callback
    case chat
    case locationShare
    var id: Self { self }
}

@MainActor
@Observable
final class AppModel {
    // Démo
    private(set) var scenario: DemoScenario
    private(set) var config: MockConfig
    private(set) var services: ServiceContainer

    // Préférences
    var language: AppLanguage = .french
    var theme: ThemePreference = .system
    var notificationPreferences: [NotificationKind: Bool] = Dictionary(
        uniqueKeysWithValues: NotificationKind.allCases.map { ($0, $0 != .personal) })

    // Navigation
    var selectedTab: AppTab = .home
    var homePath: [Route] = []
    var contractsPath: [Route] = []
    var claimsPath: [Route] = []
    var helpPath: [Route] = []
    var claimsSegment: ClaimsSegment = .inProgress

    // Présentations globales
    var isSOSSheetPresented = false
    var sosDestination: SOSDestination?
    var isDeclarationPresented = false
    var isDemoMenuPresented = false
    var toast: ToastMessage?
    var renewalToastDismissed = false

    // Données
    let user = DemoData.user
    var contracts: Loadable<[Contract]> = .idle
    var claims: Loadable<[ClaimFile]> = .idle
    var assistance: AssistanceRequest?
    var pastAssistance: [AssistanceRequest] = []
    var news: Loadable<[NewsItem]> = .idle
    /// Brouillon de déclaration gardé quand on quitte (D23), repris par D24.
    var draft: ClaimDraft?
    var lastSync: Date = DemoClock.date(2026, 12, 9, 14, 32)

    init(scenario: DemoScenario = .youssefSOS) {
        self.scenario = scenario
        self.config = scenario.config
        self.services = .mock(scenario.config)
        applyScenarioSideEffects()
    }

    var isOffline: Bool { config.isOffline }

    // MARK: Scénarios

    func switchScenario(_ new: DemoScenario) {
        scenario = new
        config = new.config
        services = .mock(new.config)
        homePath = []; contractsPath = []; claimsPath = []; helpPath = []
        selectedTab = .home
        claimsSegment = .inProgress
        renewalToastDismissed = false
        toast = nil
        contracts = .idle; claims = .idle; news = .idle; assistance = nil
        applyScenarioSideEffects()
        Task { await reloadAll() }
    }

    private func applyScenarioSideEffects() {
        draft = config.hasDraft ? Self.demoDraft : nil
        if let lang = config.preferredLanguage { language = lang } else { language = .french }
    }

    /// Brouillon d'Imane : arrêtée à « Que s'est-il passé ? » (S2, branche brouillon).
    static let demoDraft = ClaimDraft(
        territory: .abroad,
        identityConfirmed: true,
        beneficiary: .other(DemoData.salma),
        event: nil,
        when: nil,
        phone: nil,
        sendAnywayNotCovered: false,
        savedAt: DemoClock.date(2026, 12, 9, 21, 58)
    )

    // MARK: Chargement

    func reloadAll() async {
        async let a: Void = loadContracts()
        async let b: Void = loadClaims()
        async let c: Void = loadAssistance()
        async let d: Void = loadNews()
        _ = await (a, b, c, d)
    }

    func loadContracts() async {
        if contracts.value == nil { contracts = .loading }
        do { contracts = .loaded(try await services.contracts.contracts()) }
        catch { contracts = .failed(error as? ServiceError ?? .server) }
    }

    func loadClaims() async {
        if claims.value == nil { claims = .loading }
        do { claims = .loaded(try await services.claims.claims()) }
        catch { claims = .failed(error as? ServiceError ?? .server) }
    }

    func loadAssistance() async {
        assistance = try? await services.assistance.currentRequest()
        pastAssistance = (try? await services.assistance.pastRequests()) ?? []
    }

    func loadNews() async {
        if news.value == nil { news = .loading }
        do { news = .loaded(try await services.news.news()) }
        catch { news = .failed(error as? ServiceError ?? .server) }
    }

    // MARK: Dérivés

    var allContracts: [Contract] { contracts.value ?? [] }
    var activeContracts: [Contract] { allContracts.filter { !$0.isExpired } }

    /// Le contrat rappelé dans la feuille SOS : le premier actif.
    var primaryContract: Contract? { activeContracts.first }

    /// Contrat qui demande une action (alerte d'accueil). Seulement si une action est utile.
    var contractNeedingRenewal: Contract? {
        activeContracts.first {
            if case .expiringSoon = $0.status() { return true }
            return false
        }
    }

    var openClaims: [ClaimFile] { (claims.value ?? []).filter { $0.state.isOpen } }
    var closedClaims: [ClaimFile] { (claims.value ?? []).filter { !$0.state.isOpen } }

    var hasUnreadNews: Bool { (news.value ?? []).contains { !$0.isRead } }

    /// Événements proposés dans la déclaration : seulement ceux couverts par les contrats actifs (règle 7).
    var coveredEvents: [ClaimEvent] {
        ClaimEvent.allCases.filter { event in activeContracts.contains { $0.coveredEvents.contains(event) } }
    }

    func isCovered(_ event: ClaimEvent, in territory: Territory?) -> Bool {
        activeContracts.contains { $0.covers(event, in: territory) }
    }

    func contract(_ number: String) -> Contract? { allContracts.first { $0.number == number } }
    func claim(_ reference: String) -> ClaimFile? { (claims.value ?? []).first { $0.reference == reference } }

    // MARK: Actions

    func markAllNewsRead() {
        guard var list = news.value else { return }
        for i in list.indices { list[i].isRead = true }
        news = .loaded(list)
    }

    func addAttachedContract(_ contract: Contract) {
        var list = allContracts
        list.insert(contract, at: 0)
        contracts = .loaded(list)
    }

    func addSubmittedClaim(_ claim: ClaimFile) {
        var list = claims.value ?? []
        list.insert(claim, at: 0)
        claims = .loaded(list)
        draft = nil
    }

    /// Ajoute un dossier connu du serveur (par exemple un doublon trouvé) pour pouvoir l'ouvrir.
    func ensureClaim(_ claim: ClaimFile) {
        var list = claims.value ?? []
        guard !list.contains(where: { $0.reference == claim.reference }) else { return }
        list.insert(claim, at: 0)
        claims = .loaded(list)
    }

    func markDocumentSent(for reference: String) {
        guard var list = claims.value, let i = list.firstIndex(where: { $0.reference == reference }) else { return }
        list[i].requestedDocument?.isSent = true
        claims = .loaded(list)
    }

    func completeAssistance() {
        guard var current = assistance else { return }
        current.state = .done(at: DemoClock.now)
        assistance = current
    }

    func showToast(_ kind: ToastMessage.Kind, _ message: String) {
        toast = ToastMessage(kind: kind, message: message)
    }

    /// Ouvre un écran dans l'onglet voulu (par exemple depuis l'accueil ou une notification).
    func open(_ route: Route, in tab: AppTab) {
        selectedTab = tab
        switch tab {
        case .home: homePath.append(route)
        case .contracts: contractsPath.append(route)
        case .claims: claimsPath.append(route)
        case .help: helpPath.append(route)
        }
    }

    func startDeclaration() {
        isDeclarationPresented = true
    }

    func showClaimsHistory() {
        claimsSegment = .history
        claimsPath = []
        selectedTab = .claims
    }
}
