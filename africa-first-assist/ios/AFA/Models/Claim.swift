import Foundation

/// Ce qui s'est passé. On classe par événement, jamais par contrat (règle 7).
enum ClaimEvent: String, CaseIterable, Hashable, Sendable, Identifiable {
    // Véhicule
    case breakdown, vehicleAccident, towing
    // Santé
    case illness, bodilyInjury, hospitalization
    // Voyage
    case luggage, papers, earlyReturn
    // Décès : parcours à part, ton calme (règle 8)
    case death

    var id: String { rawValue }

    enum Category: String, CaseIterable, Hashable, Sendable {
        case vehicle, health, travel, death

        /// Clé de traduction du titre de groupe.
        var title: String {
            switch self {
            case .vehicle: return "Véhicule"
            case .health: return "Santé"
            case .travel: return "Voyage"
            case .death: return "Décès"
            }
        }
    }

    var category: Category {
        switch self {
        case .breakdown, .vehicleAccident, .towing: return .vehicle
        case .illness, .bodilyInjury, .hospitalization: return .health
        case .luggage, .papers, .earlyReturn: return .travel
        case .death: return .death
        }
    }

    /// Clé de traduction du libellé.
    var title: String {
        switch self {
        case .breakdown: return "Panne"
        case .vehicleAccident: return "Accident"
        case .towing: return "Remorquage"
        case .illness: return "Maladie"
        case .bodilyInjury: return "Accident corporel"
        case .hospitalization: return "Hospitalisation"
        case .luggage: return "Bagages"
        case .papers: return "Papiers"
        case .earlyReturn: return "Retour anticipé"
        case .death: return "Décès"
        }
    }

    /// Nom de l'icône 3D décorative dans Assets.xcassets (jamais dans la barre d'onglets).
    var illustration: String? {
        switch self {
        case .breakdown: return "Icone3D-panne"
        case .vehicleAccident: return "Icone3D-accident"
        case .towing: return "Icone3D-depannage"
        case .illness: return "Icone3D-maladie"
        case .bodilyInjury: return "Icone3D-accident-corporel"
        case .hospitalization: return "Icone3D-hospitalisation"
        case .luggage: return "Icone3D-bagages"
        case .papers: return "Icone3D-papiers"
        case .earlyReturn: return "Icone3D-retour-anticipe"
        case .death: return nil
        }
    }
}

struct ClaimStep: Hashable, Sendable, Identifiable {
    enum Status: Hashable, Sendable { case done, current, upcoming }
    var id: String { title }
    let title: String
    let date: Date?
    let status: Status
}

/// Pièce demandée par le chargé : quoi, pourquoi, comment.
struct RequestedDocument: Hashable, Sendable {
    let what: String
    let why: String
    let how: String
    var isSent: Bool = false
}

struct AdvisorMessage: Hashable, Sendable {
    let author: String
    let text: String
    let date: Date
}

enum ClaimState: Hashable, Sendable {
    case inProgress(step: Int, of: Int)
    case reimbursed(amountMAD: Int, on: Date)
    case refused(reason: String, on: Date)

    var isOpen: Bool {
        if case .inProgress = self { return true }
        return false
    }
}

/// Dossier sinistre, né d'une déclaration (références SIN-…). Garde ses étapes.
struct ClaimFile: Identifiable, Hashable, Sendable {
    var id: String { reference }
    let reference: String
    let event: ClaimEvent
    let beneficiaryName: String
    let declaredAt: Date
    var state: ClaimState
    let steps: [ClaimStep]
    let nextStep: String?
    let delay: String?
    var requestedDocument: RequestedDocument?
    let advisorMessage: AdvisorMessage?
    let documents: [ContractDocument]
    let contractNumber: String
}

/// Demande d'assistance, née d'un appel SOS. Pas d'étapes : seulement l'heure d'arrivée estimée (règle 4).
struct AssistanceRequest: Identifiable, Hashable, Sendable {
    enum State: Hashable, Sendable { case inProgress, done(at: Date) }
    var id: String { reference }
    let reference: String
    /// Clé de traduction : « Dépannage »
    let kind: String
    let createdAt: Date
    let estimatedArrival: Date
    var state: State
}

struct NewsItem: Identifiable, Hashable, Sendable {
    let id: String
    /// Contenu inventé : commence toujours par « [Exemple] » (règle 11).
    let title: String
    let summary: String
    let date: Date
    var isRead: Bool
}

struct UserProfile: Hashable, Sendable {
    let firstName: String
    let lastName: String
    let phone: PhoneNumber
    var fullName: String { "\(firstName) \(lastName)" }
}
