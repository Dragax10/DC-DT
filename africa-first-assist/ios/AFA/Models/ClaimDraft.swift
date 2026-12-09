import Foundation

/// Quand l'événement a eu lieu (étape 5).
enum WhenAnswer: Hashable, Sendable {
    case today, yesterday, date(Date)

    func resolved(now: Date = DemoClock.now) -> Date {
        switch self {
        case .today: return now
        case .yesterday: return DemoClock.calendar.date(byAdding: .day, value: -1, to: now) ?? now
        case .date(let d): return d
        }
    }
}

/// Pour qui (étape 3) : « Moi » ou un autre bénéficiaire. On ne dit jamais « proche » (règle 2).
enum BeneficiaryAnswer: Hashable, Sendable {
    case me(Beneficiary)
    case other(Beneficiary)

    var beneficiary: Beneficiary {
        switch self {
        case .me(let b), .other(let b): return b
        }
    }

    var isMe: Bool {
        if case .me = self { return true }
        return false
    }
}

/// Réponses de la déclaration. Rien n'est envoyé avant « Confirmer et envoyer » (règle 9).
struct ClaimDraft: Hashable, Sendable {
    var territory: Territory?
    var identityConfirmed = false
    var beneficiary: BeneficiaryAnswer?
    var event: ClaimEvent?
    var when: WhenAnswer?
    var phone: String?
    /// « Envoyer quand même » choisi pour un cas non couvert.
    var sendAnywayNotCovered = false
    var savedAt: Date?

    var isEmpty: Bool {
        territory == nil && !identityConfirmed && beneficiary == nil && event == nil && when == nil && phone == nil
    }

    var isComplete: Bool {
        territory != nil && identityConfirmed && beneficiary != nil && event != nil && when != nil && phone != nil
    }
}
