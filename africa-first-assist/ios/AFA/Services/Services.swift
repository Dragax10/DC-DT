import Foundation

/// Erreurs des services. Les messages affichés disent ce qui s'est passé et comment s'en sortir.
enum ServiceError: Error, Hashable, Sendable {
    case offline
    case server
    case notFound
}

enum AttachResult: Hashable, Sendable {
    case attached(Contract)
    case notFound
    case alreadyAttached(Contract)
}

struct CallbackConfirmation: Hashable, Sendable {
    let phone: String
    /// [Exemple] délai estimé, à confirmer par les opérations d'AFA.
    let estimatedDelayMinutes: Int
}

enum LocationOutcome: Hashable, Sendable {
    case shared
    case denied
}

// MARK: - Protocoles (à remplacer par les vrais services quand le backend existera)

protocol ContractServicing: Sendable {
    func contracts() async throws -> [Contract]
    func attach(number: String, existing: [Contract]) async throws -> AttachResult
}

protocol ClaimServicing: Sendable {
    func claims() async throws -> [ClaimFile]
    func find(reference: String, in claims: [ClaimFile]) async throws -> ClaimFile?
    /// Un dossier déclaré dans les dernières 24 h pour la même personne (D09).
    func duplicate(for draft: ClaimDraft, in claims: [ClaimFile]) async -> ClaimFile?
    func submit(_ draft: ClaimDraft) async throws -> ClaimFile
    func uploadDocument(for reference: String, fileName: String) async throws
}

protocol AssistanceServicing: Sendable {
    func currentRequest() async throws -> AssistanceRequest?
    func pastRequests() async throws -> [AssistanceRequest]
    func requestCallback(phone: String) async throws -> CallbackConfirmation
    /// Le lien de position vient du SMS du plateau. L'app ne transmet rien d'elle-même (règle 3).
    func sharePosition() async throws -> LocationOutcome
    func sendLandmark(_ text: String) async throws
}

protocol NewsServicing: Sendable {
    func news() async throws -> [NewsItem]
}
