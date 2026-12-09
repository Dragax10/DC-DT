import Foundation

/// Numéro de téléphone : texte affiché (chiffres occidentaux, groupes de deux) et numéro à composer.
struct PhoneNumber: Hashable, Sendable {
    let display: String
    let dial: String

    var telURL: URL? { URL(string: "tel:\(dial)") }
}

enum ProductKind: String, Hashable, Sendable {
    case auto, voyage, sante
}

/// Où l'événement a eu lieu. Détecté par la position, confirmé par la personne.
enum Territory: String, Hashable, Sendable, CaseIterable {
    case morocco, abroad
}

enum ContractStatus: Hashable, Sendable {
    case active
    case expiringSoon(days: Int)
    case expired

    /// Seuil d'alerte de renouvellement (standards 3.4 : contrat qui expire dans 30 jours).
    static let expiringThresholdDays = 30
}

struct Beneficiary: Identifiable, Hashable, Sendable {
    let id: String
    let fullName: String
    /// Clé de traduction : « Titulaire », « Épouse », « Fils »…
    let relation: String
    let isHolder: Bool
}

/// Une garantie écrite en langage simple.
struct Guarantee: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let summary: String
    let isCovered: Bool
}

struct ContractDocument: Identifiable, Hashable, Sendable {
    enum Kind: Hashable, Sendable { case attestation, conditions, receipt, letter }
    let id: String
    let title: String
    let kind: Kind
}

struct Contract: Identifiable, Hashable, Sendable {
    var id: String { number }
    let number: String
    /// Clé de traduction du nom du produit (« Assistance Auto »).
    let product: String
    let kind: ProductKind
    let since: Date
    let validUntil: Date
    let beneficiaries: [Beneficiary]
    let guarantees: [Guarantee]
    let documents: [ContractDocument]
    /// Événements que ce contrat couvre. Sert à ne proposer que ce qui est couvert (règle 7).
    let coveredEvents: [ClaimEvent]
    /// Où ce contrat s'applique. [Exemple] règle de démonstration, à confirmer par le métier.
    let territories: Set<Territory>
    let advisorPhone: PhoneNumber
    /// Dernière synchronisation : affichée hors ligne (« mis à jour le… »).
    let updatedAt: Date

    func status(at now: Date = DemoClock.now) -> ContractStatus {
        if validUntil < now { return .expired }
        let days = DemoClock.days(from: now, to: validUntil)
        if days <= ContractStatus.expiringThresholdDays { return .expiringSoon(days: days) }
        return .active
    }

    var isExpired: Bool {
        if case .expired = status() { return true }
        return false
    }

    func covers(_ event: ClaimEvent, in territory: Territory?) -> Bool {
        guard !isExpired, coveredEvents.contains(event) else { return false }
        guard let territory else { return true }
        return territories.contains(territory)
    }
}
