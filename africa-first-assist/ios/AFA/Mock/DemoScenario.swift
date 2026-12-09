import Foundation

/// Scénarios du menu de démo caché (appui long sur le titre « Accueil »).
/// Repris de prototype/2026-12-02-scenarios-demo.md, plus « hors ligne » et « aucun contrat ».
enum DemoScenario: String, CaseIterable, Identifiable, Sendable {
    case youssefSOS
    case imaneDeclares
    case fatimaFollows
    case hassanContracts
    case errors
    case offline
    case noContract

    var id: String { rawValue }

    /// Clé de traduction du titre de la carte du menu.
    var title: String {
        switch self {
        case .youssefSOS: return "Youssef · panne de nuit"
        case .imaneDeclares: return "Imane déclare un sinistre"
        case .fatimaFollows: return "Fatima suit un dossier"
        case .hassanContracts: return "Hassan, ses contrats et une alerte"
        case .errors: return "Quand ça se passe mal"
        case .offline: return "Hors ligne"
        case .noContract: return "Aucun contrat actif"
        }
    }

    /// Clé de traduction : le besoin du persona.
    var need: String {
        switch self {
        case .youssefSOS: return "Obtenir de l'aide tout de suite, sous stress, de nuit."
        case .imaneDeclares: return "Déclarer vite, en écrivant, sans formulaire."
        case .fatimaFollows: return "Savoir où en est un dossier et quoi fournir."
        case .hassanContracts: return "Comprendre ce qui est couvert et ne pas laisser expirer un contrat."
        case .errors: return "Ne jamais rester bloqué : envoi impossible, rappel impossible, position refusée, lien expiré."
        case .offline: return "Sans réseau : l'appel marche toujours, le contrat reste lisible."
        case .noContract: return "Aucun contrat actif : le SOS reste disponible."
        }
    }

    var config: MockConfig {
        var c = MockConfig()
        switch self {
        case .youssefSOS:
            c.hasAssistanceInProgress = true
        case .imaneDeclares:
            c.hasDraft = true
            c.duplicateWithin24h = true
            c.detectedTerritory = .abroad
        case .fatimaFollows:
            c.hasClaimInProgress = true
            c.showRequestedDocumentNotification = true
        case .hassanContracts:
            c.showRenewalToast = true
            c.preferredLanguage = .arabic
        case .errors:
            c.submitFails = true
            c.callbackFails = true
            c.uploadFails = true
            c.locationDenied = true
            c.trackingLinkExpired = true
            c.hasClaimInProgress = true
        case .offline:
            c.isOffline = true
            c.hasAssistanceInProgress = true
        case .noContract:
            c.contractSet = .none
            c.showRenewalToast = false
        }
        return c
    }
}

enum AppLanguage: String, CaseIterable, Identifiable, Sendable {
    case french = "fr"
    case arabic = "ar"

    var id: String { rawValue }
    /// ar_MA : chiffres occidentaux et mois marocains (design/flows/rtl-conventions.md, R1 et R5).
    var localeIdentifier: String { self == .french ? "fr_MA" : "ar_MA" }
    var isRightToLeft: Bool { self == .arabic }
    /// Nom de la langue, écrit dans la langue elle-même.
    var nativeName: String { self == .french ? "Français" : "العربية" }
}

/// Réglages des services simulés pour un scénario.
struct MockConfig: Hashable, Sendable {
    enum ContractSet: Hashable, Sendable { case youssef, single, none }

    var contractSet: ContractSet = .youssef
    var hasAssistanceInProgress = false
    var hasClaimInProgress = false
    /// Lieu détecté par la position (suggestion marquée d'une étincelle dans la déclaration).
    var detectedTerritory: Territory = .morocco
    var hasDraft = false
    var duplicateWithin24h = false
    var showRenewalToast = true
    var showRequestedDocumentNotification = false
    var isOffline = false
    var submitFails = false
    var callbackFails = false
    var uploadFails = false
    var locationDenied = false
    var trackingLinkExpired = false
    var preferredLanguage: AppLanguage? = nil
    /// Latence simulée du réseau, en millisecondes.
    var latencyMs: Int = 700
}
