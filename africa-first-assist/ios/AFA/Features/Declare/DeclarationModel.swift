import Foundation
import Observation

/// Les 7 étapes de la déclaration (« Étape n sur 7 »).
enum DeclarationStep: Int, CaseIterable, Hashable, Sendable {
    case territory = 1, identity, beneficiary, event, when, phone, summary
    static let total = 7
}

/// Où en est le chat de déclaration.
enum DeclarationPhase: Hashable, Sendable {
    /// D21 : un dossier est déjà en cours (une déclaration à la fois).
    case claimInProgress(ClaimFile)
    /// D24 : reprendre un brouillon.
    case resumeDraft
    /// D02 : « Rien n'est envoyé avant votre confirmation ».
    case welcome
    case asking(DeclarationStep)
    /// « Ce n'est pas moi » à l'étape identité : identité non modifiable, on appelle.
    case identityMismatch
    /// D14 : cas non couvert, jamais bloqué (« Envoyer quand même »).
    case notCovered(ClaimEvent)
    /// D09 : un dossier pour la même personne dans les dernières 24 h.
    case duplicate(ClaimFile)
    case sending
    /// D11 : dossier créé, référence et SMS de confirmation.
    case sent(ClaimFile)
    /// D16 : envoi impossible, réponses gardées.
    case failed(attempts: Int)
}

/// Une ligne du chat. Le texte est choisi par la vue (localisation), le modèle ne garde que le sens.
enum ChatLine: Hashable, Sendable, Identifiable {
    case welcome(firstName: String)
    case question(DeclarationStep, deathTone: Bool)
    case answer(DeclarationStep)
    case deathCondolence
    case editing(DeclarationStep)

    var id: String {
        switch self {
        case .welcome: return "welcome"
        case .question(let s, _): return "q\(s.rawValue)"
        case .answer(let s): return "a\(s.rawValue)"
        case .deathCondolence: return "death"
        case .editing(let s): return "edit\(s.rawValue)"
        }
    }
}

/// Logique de la déclaration. Sans SwiftUI : vérifiable sur n'importe quelle machine.
/// Règle 9 : rien n'est envoyé avant `confirmAndSend()`. On peut toujours modifier ou recommencer.
@MainActor
@Observable
final class DeclarationModel {
    private(set) var phase: DeclarationPhase = .welcome
    private(set) var draft = ClaimDraft()
    private(set) var isTyping = false
    /// Étape en cours de modification depuis le récapitulatif.
    private(set) var editing: DeclarationStep?

    let user: UserProfile
    let holder: Beneficiary
    let otherBeneficiaries: [Beneficiary]
    let detectedTerritory: Territory
    let contractNumbers: [String]
    @ObservationIgnored private let coveredEvents: [ClaimEvent]
    @ObservationIgnored private let isCovered: (ClaimEvent, Territory?) -> Bool
    @ObservationIgnored private let claimService: any ClaimServicing
    @ObservationIgnored private let existingClaims: [ClaimFile]
    @ObservationIgnored var typingDelayNanoseconds: UInt64 = 550_000_000
    static let maxAttempts = 3

    init(user: UserProfile,
         holder: Beneficiary,
         otherBeneficiaries: [Beneficiary],
         detectedTerritory: Territory,
         contractNumbers: [String],
         coveredEvents: [ClaimEvent],
         isCovered: @escaping (ClaimEvent, Territory?) -> Bool,
         claimService: any ClaimServicing,
         existingClaims: [ClaimFile],
         openClaim: ClaimFile?,
         savedDraft: ClaimDraft?) {
        self.user = user
        self.holder = holder
        self.otherBeneficiaries = otherBeneficiaries
        self.detectedTerritory = detectedTerritory
        self.contractNumbers = contractNumbers
        self.coveredEvents = coveredEvents
        self.isCovered = isCovered
        self.claimService = claimService
        self.existingClaims = existingClaims
        if let openClaim {
            phase = .claimInProgress(openClaim)
        } else if let savedDraft, !savedDraft.isEmpty {
            draft = savedDraft
            phase = .resumeDraft
        } else {
            phase = .welcome
        }
    }

    // MARK: Dérivés

    var isDeathFlow: Bool { draft.event == .death }

    /// Numéro de l'étape affichée (« Étape n sur 7 »), ou nil hors des étapes.
    var currentStepNumber: Int? {
        switch phase {
        case .asking(let s): return s.rawValue
        case .notCovered: return DeclarationStep.event.rawValue
        case .duplicate: return DeclarationStep.summary.rawValue
        case .identityMismatch: return DeclarationStep.identity.rawValue
        default: return nil
        }
    }

    /// Événements proposés : seulement ceux couverts par les contrats (règle 7).
    /// Le décès n'est pas proposé pour soi-même (D15b).
    var eventOptions: [ClaimEvent] {
        let forMe = draft.beneficiary?.isMe ?? true
        return coveredEvents.filter { !(forMe && $0 == .death) }
    }

    /// Le fil du chat, reconstruit à partir des réponses : il ne peut pas se désynchroniser.
    var transcript: [ChatLine] {
        var lines: [ChatLine] = [.welcome(firstName: user.firstName)]
        guard case .asking = phase else {
            if case .welcome = phase { return lines }
            if case .resumeDraft = phase { return lines }
            if case .claimInProgress = phase { return lines }
            return lines + answeredLines()
        }
        lines += answeredLines()
        if case .asking(let step) = phase, step != .summary {
            if editing == step { lines.append(.editing(step)) }
            lines.append(.question(step, deathTone: isDeathFlow))
        }
        return lines
    }

    private func answeredLines() -> [ChatLine] {
        var lines: [ChatLine] = []
        for step in DeclarationStep.allCases where step != .summary {
            guard isAnswered(step) else { break }
            if editing == step, case .asking(step) = phase { break }
            lines.append(.question(step, deathTone: false))
            lines.append(.answer(step))
            if step == .event, draft.event == .death { lines.append(.deathCondolence) }
        }
        return lines
    }

    func isAnswered(_ step: DeclarationStep) -> Bool {
        switch step {
        case .territory: return draft.territory != nil
        case .identity: return draft.identityConfirmed
        case .beneficiary: return draft.beneficiary != nil
        case .event: return draft.event != nil
        case .when: return draft.when != nil
        case .phone: return draft.phone != nil
        case .summary: return draft.isComplete
        }
    }

    private var firstUnanswered: DeclarationStep {
        DeclarationStep.allCases.first { !isAnswered($0) } ?? .summary
    }

    // MARK: Entrées

    func start() {
        draft = ClaimDraft()
        editing = nil
        phase = .asking(.territory)
    }

    func resumeDraft() {
        editing = nil
        phase = .asking(firstUnanswered)
    }

    /// Recommencer : rien n'a été envoyé (D13).
    func restart() {
        draft = ClaimDraft()
        editing = nil
        phase = .welcome
    }

    /// Quitter : renvoie le brouillon à garder (D23), ou nil s'il est vide ou déjà envoyé.
    func draftToKeep() -> ClaimDraft? {
        if case .sent = phase { return nil }
        guard !draft.isEmpty else { return nil }
        var kept = draft
        kept.savedAt = DemoClock.now
        return kept
    }

    // MARK: Réponses

    func answerTerritory(_ territory: Territory) async {
        draft.territory = territory
        await advance(from: .territory)
    }

    func confirmIdentity() async {
        draft.identityConfirmed = true
        await advance(from: .identity)
    }

    func rejectIdentity() {
        phase = .identityMismatch
    }

    func answerBeneficiary(_ answer: BeneficiaryAnswer) async {
        draft.beneficiary = answer
        // Le décès n'existe pas pour soi-même : on efface un choix devenu impossible.
        if answer.isMe, draft.event == .death { draft.event = nil }
        await advance(from: .beneficiary)
    }

    func answerEvent(_ event: ClaimEvent) async {
        draft.event = event
        draft.sendAnywayNotCovered = false
        if !isCovered(event, draft.territory) {
            await typing()
            phase = .notCovered(event)
            return
        }
        await advance(from: .event)
    }

    /// D14 : « Envoyer quand même ». Jamais bloqué : un gestionnaire décidera.
    func sendAnyway() async {
        draft.sendAnywayNotCovered = true
        await advance(from: .event)
    }

    func answerWhen(_ when: WhenAnswer) async {
        draft.when = when
        await advance(from: .when)
    }

    func answerPhone(_ phone: String) async {
        draft.phone = phone
        await advance(from: .phone)
    }

    /// « Modifier » sur une ligne du récapitulatif ou du chat.
    func edit(_ step: DeclarationStep) {
        guard step != .summary else { return }
        editing = step
        phase = .asking(step)
    }

    func cancelEditing() {
        editing = nil
        phase = draft.isComplete ? .asking(.summary) : .asking(firstUnanswered)
    }

    func backToSummary() {
        editing = nil
        phase = .asking(.summary)
    }

    func backToEvent() {
        draft.event = nil
        editing = nil
        phase = .asking(.event)
    }

    private func advance(from step: DeclarationStep) async {
        await typing()
        let wasEditing = editing != nil
        editing = nil
        // Après une modification, on revient au récapitulatif. Qui, quoi ou quand : on revérifie le doublon.
        if wasEditing && draft.isComplete {
            if [.beneficiary, .event, .when].contains(step), await checkDuplicate() { return }
            phase = .asking(.summary)
            return
        }
        let next = firstUnanswered
        if next == .summary {
            if await checkDuplicate() { return }
        }
        phase = .asking(next)
    }

    private func checkDuplicate() async -> Bool {
        if let duplicate = await claimService.duplicate(for: draft, in: existingClaims) {
            phase = .duplicate(duplicate)
            return true
        }
        return false
    }

    private func typing() async {
        guard typingDelayNanoseconds > 0, !isDeathFlow else { return }
        isTyping = true
        try? await Task.sleep(nanoseconds: typingDelayNanoseconds)
        isTyping = false
    }

    // MARK: Envoi

    /// La seule méthode qui envoie quelque chose (règle 9).
    func confirmAndSend() async -> ClaimFile? {
        guard draft.isComplete else { return nil }
        let previous: Int
        if case .failed(let attempts) = phase { previous = attempts } else { previous = 0 }
        phase = .sending
        do {
            let file = try await claimService.submit(draft)
            phase = .sent(file)
            return file
        } catch {
            phase = .failed(attempts: previous + 1)
            return nil
        }
    }

    var canRetry: Bool {
        if case .failed(let attempts) = phase { return attempts < Self.maxAttempts }
        return false
    }
}

extension AppModel {
    /// Prépare la déclaration avec ce qu'AFA sait déjà (identité, bénéficiaires, contrats) : règle 6.
    func makeDeclarationModel() -> DeclarationModel {
        let active = activeContracts
        var others: [Beneficiary] = []
        for b in active.flatMap(\.beneficiaries) where !b.isHolder && !others.contains(b) {
            others.append(b)
        }
        let holder = active.flatMap(\.beneficiaries).first(where: \.isHolder) ?? DemoData.youssef
        return DeclarationModel(
            user: user,
            holder: holder,
            otherBeneficiaries: others,
            detectedTerritory: config.detectedTerritory,
            contractNumbers: active.map(\.number),
            coveredEvents: coveredEvents,
            isCovered: { event, territory in active.contains { $0.covers(event, in: territory) } },
            claimService: services.claims,
            existingClaims: claims.value ?? [],
            openClaim: openClaims.first,
            savedDraft: draft
        )
    }
}
