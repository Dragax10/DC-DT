import Foundation

/// Attente simulée du réseau. Échoue tout de suite si l'app est hors ligne.
private func simulateNetwork(_ config: MockConfig, factor: Double = 1) async throws {
    if config.isOffline { throw ServiceError.offline }
    let ms = Int(Double(config.latencyMs) * factor)
    try await Task.sleep(nanoseconds: UInt64(max(ms, 0)) * 1_000_000)
}

final class MockContractService: ContractServicing {
    let config: MockConfig
    init(config: MockConfig) { self.config = config }

    func contracts() async throws -> [Contract] {
        // Hors ligne, les contrats restent lisibles (copie locale), avec « mis à jour le… ».
        if !config.isOffline { try await simulateNetwork(config) }
        return DemoData.contracts(for: config.contractSet)
    }

    func attach(number: String, existing: [Contract]) async throws -> AttachResult {
        try await simulateNetwork(config, factor: 1.5)
        let normalized = number.uppercased().trimmingCharacters(in: .whitespacesAndNewlines)
        if let already = existing.first(where: { $0.number == normalized }) {
            return .alreadyAttached(already)
        }
        if let found = DemoData.attachableContracts[normalized] {
            return .attached(found)
        }
        return .notFound
    }
}

final class MockClaimService: ClaimServicing {
    let config: MockConfig
    init(config: MockConfig) { self.config = config }

    func claims() async throws -> [ClaimFile] {
        if !config.isOffline { try await simulateNetwork(config) }
        var list: [ClaimFile] = []
        if config.hasClaimInProgress { list.append(DemoData.claimInProgress) }
        if config.contractSet != .none {
            list.append(DemoData.claimReimbursed)
            list.append(DemoData.claimRefused)
        }
        return list
    }

    func find(reference: String, in claims: [ClaimFile]) async throws -> ClaimFile? {
        try await simulateNetwork(config, factor: 0.6)
        let ref = reference.uppercased().trimmingCharacters(in: .whitespacesAndNewlines)
        return claims.first { $0.reference == ref }
    }

    func duplicate(for draft: ClaimDraft, in claims: [ClaimFile]) async -> ClaimFile? {
        guard config.duplicateWithin24h, let who = draft.beneficiary?.beneficiary else { return nil }
        // Démo : un dossier « Salma Bennani » déclaré hier soir.
        guard who.id == DemoData.salma.id else { return nil }
        return ClaimFile(
            reference: "SIN-2026-12-0131",
            event: draft.event ?? .hospitalization,
            beneficiaryName: who.fullName,
            declaredAt: DemoClock.date(2026, 12, 8, 21, 10),
            state: .inProgress(step: 1, of: 3),
            steps: [
                ClaimStep(title: "Dossier reçu", date: DemoClock.date(2026, 12, 8, 21, 10), status: .current),
                ClaimStep(title: "Dossier en cours d'étude", date: nil, status: .upcoming),
                ClaimStep(title: "Décision", date: nil, status: .upcoming),
            ],
            nextStep: "Étude du dossier",
            delay: "Réponse estimée sous 48 h",
            requestedDocument: nil,
            advisorMessage: nil,
            documents: [],
            contractNumber: "VOY-2026-1127"
        )
    }

    func submit(_ draft: ClaimDraft) async throws -> ClaimFile {
        try await simulateNetwork(config, factor: 2.5)
        if config.submitFails { throw ServiceError.server }
        let who = draft.beneficiary?.beneficiary.fullName ?? DemoData.user.fullName
        return ClaimFile(
            reference: "SIN-2026-12-0137",
            event: draft.event ?? .illness,
            beneficiaryName: who,
            declaredAt: DemoClock.now,
            state: .inProgress(step: 1, of: 3),
            steps: [
                ClaimStep(title: "Dossier reçu", date: DemoClock.now, status: .current),
                ClaimStep(title: "Dossier en cours d'étude", date: nil, status: .upcoming),
                ClaimStep(title: "Décision", date: nil, status: .upcoming),
            ],
            nextStep: "Un chargé AFA étudie votre dossier",
            delay: "Réponse estimée sous 48 h",
            requestedDocument: nil,
            advisorMessage: nil,
            documents: [],
            contractNumber: draft.territory == .abroad ? "VOY-2026-1127" : "AUTO-2026-0481"
        )
    }

    func uploadDocument(for reference: String, fileName: String) async throws {
        try await simulateNetwork(config, factor: 3)
        if config.uploadFails { throw ServiceError.server }
    }
}

final class MockAssistanceService: AssistanceServicing {
    let config: MockConfig
    init(config: MockConfig) { self.config = config }

    func currentRequest() async throws -> AssistanceRequest? {
        if !config.isOffline { try await simulateNetwork(config, factor: 0.5) }
        return config.hasAssistanceInProgress ? DemoData.assistanceInProgress : nil
    }

    func pastRequests() async throws -> [AssistanceRequest] {
        config.contractSet == .none ? [] : [DemoData.pastAssistance]
    }

    func requestCallback(phone: String) async throws -> CallbackConfirmation {
        try await simulateNetwork(config, factor: 2)
        if config.callbackFails { throw ServiceError.server }
        return CallbackConfirmation(phone: phone, estimatedDelayMinutes: 10)
    }

    func sharePosition() async throws -> LocationOutcome {
        try await simulateNetwork(config)
        return config.locationDenied ? .denied : .shared
    }

    func sendLandmark(_ text: String) async throws {
        try await simulateNetwork(config)
    }
}

final class MockNewsService: NewsServicing {
    let config: MockConfig
    init(config: MockConfig) { self.config = config }

    func news() async throws -> [NewsItem] {
        if !config.isOffline { try await simulateNetwork(config, factor: 0.8) }
        return DemoData.news
    }
}

/// Regroupe les services. Un seul endroit à changer pour brancher le vrai backend.
struct ServiceContainer: Sendable {
    let contracts: any ContractServicing
    let claims: any ClaimServicing
    let assistance: any AssistanceServicing
    let news: any NewsServicing

    static func mock(_ config: MockConfig) -> ServiceContainer {
        ServiceContainer(
            contracts: MockContractService(config: config),
            claims: MockClaimService(config: config),
            assistance: MockAssistanceService(config: config),
            news: MockNewsService(config: config)
        )
    }
}
