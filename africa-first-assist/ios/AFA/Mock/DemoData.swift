import Foundation

/// Données de démo. Elles reprennent les personas et les wireframes validés
/// (compte Youssef Bennani, son épouse Salma, son fils Adam).
/// Tout contenu métier inventé (garanties, délais, montants non fournis) commence par « [Exemple] ».
enum DemoData {
    static let assistancePhone = PhoneNumber(display: "05 22 00 00 00", dial: "+212522000000")
    static let assistancePhoneFromAbroad = PhoneNumber(display: "+212 5 22 00 00 00", dial: "+212522000000")
    static let advisorPhone = PhoneNumber(display: "05 22 31 64 20", dial: "+212522316420")

    static let user = UserProfile(
        firstName: "Youssef",
        lastName: "Bennani",
        phone: PhoneNumber(display: "+212 6 12 34 56 78", dial: "+212612345678")
    )

    static let youssef = Beneficiary(id: "b-youssef", fullName: "Youssef Bennani", relation: "Titulaire", isHolder: true)
    static let salma = Beneficiary(id: "b-salma", fullName: "Salma Bennani", relation: "Épouse", isHolder: false)
    static let adam = Beneficiary(id: "b-adam", fullName: "Adam Bennani", relation: "Fils", isHolder: false)
    static let family = [youssef, salma, adam]

    static let auto = Contract(
        number: "AUTO-2026-0481",
        product: "Assistance Auto",
        kind: .auto,
        since: DemoClock.date(2026, 3, 1),
        validUntil: DemoClock.date(2027, 2, 28),
        beneficiaries: family,
        guarantees: [
            Guarantee(id: "g-auto-1", title: "[Exemple] Dépannage sur place",
                      summary: "Si votre voiture tombe en panne, un dépanneur vient vous aider, de jour comme de nuit.", isCovered: true),
            Guarantee(id: "g-auto-2", title: "[Exemple] Remorquage",
                      summary: "Si la voiture ne peut pas repartir, elle est remorquée jusqu'au garage le plus près.", isCovered: true),
            Guarantee(id: "g-auto-3", title: "[Exemple] Retour des passagers",
                      summary: "Si la voiture reste au garage, nous organisons votre retour et celui des passagers.", isCovered: true),
            Guarantee(id: "g-auto-4", title: "Pas couvert : les réparations du véhicule",
                      summary: "Les pièces et la main-d'œuvre du garage restent à votre charge.", isCovered: false),
        ],
        documents: [
            ContractDocument(id: "d-auto-1", title: "Attestation d'assistance", kind: .attestation),
            ContractDocument(id: "d-auto-2", title: "Conditions générales", kind: .conditions),
        ],
        coveredEvents: [.breakdown, .vehicleAccident, .towing],
        territories: [.morocco],
        advisorPhone: advisorPhone,
        updatedAt: DemoClock.date(2026, 12, 9, 14, 32)
    )

    static let travel = Contract(
        number: "VOY-2026-1127",
        product: "Assistance Voyage",
        kind: .voyage,
        since: DemoClock.date(2026, 1, 1),
        validUntil: DemoClock.date(2026, 12, 31),
        beneficiaries: family,
        guarantees: [
            Guarantee(id: "g-voy-1", title: "[Exemple] Frais médicaux à l'étranger",
                      summary: "Si vous tombez malade ou êtes blessé pendant le voyage, les soins sont pris en charge.", isCovered: true),
            Guarantee(id: "g-voy-2", title: "[Exemple] Hospitalisation et rapatriement",
                      summary: "Si vous êtes hospitalisé, nous organisons votre retour au Maroc quand les médecins le permettent.", isCovered: true),
            Guarantee(id: "g-voy-3", title: "[Exemple] Bagages et papiers",
                      summary: "Si vos bagages ou vos papiers sont perdus ou volés, nous vous aidons à les remplacer.", isCovered: true),
            Guarantee(id: "g-voy-4", title: "[Exemple] Retour anticipé",
                      summary: "Si un événement grave touche votre famille au Maroc, nous organisons votre retour.", isCovered: true),
            Guarantee(id: "g-voy-5", title: "Pas couvert : les soins au Maroc",
                      summary: "Ce contrat couvre les voyages à l'étranger seulement.", isCovered: false),
        ],
        documents: [
            ContractDocument(id: "d-voy-1", title: "Attestation de voyage", kind: .attestation),
            ContractDocument(id: "d-voy-2", title: "Conditions générales", kind: .conditions),
        ],
        coveredEvents: [.illness, .bodilyInjury, .hospitalization, .luggage, .papers, .earlyReturn, .death],
        territories: [.abroad],
        advisorPhone: advisorPhone,
        updatedAt: DemoClock.date(2026, 12, 9, 14, 32)
    )

    static let expiredTravel = Contract(
        number: "VOY-2025-0874",
        product: "Assistance Voyage",
        kind: .voyage,
        since: DemoClock.date(2025, 1, 1),
        validUntil: DemoClock.date(2025, 12, 31),
        beneficiaries: family,
        guarantees: travel.guarantees,
        documents: [ContractDocument(id: "d-voy25-1", title: "Conditions générales", kind: .conditions)],
        coveredEvents: travel.coveredEvents,
        territories: [.abroad],
        advisorPhone: advisorPhone,
        updatedAt: DemoClock.date(2026, 1, 2, 9, 0)
    )

    static func contracts(for set: MockConfig.ContractSet) -> [Contract] {
        switch set {
        case .youssef: return [auto, travel, expiredTravel]
        case .single: return [auto]
        case .none: return [expiredTravel]
        }
    }

    /// Numéros qu'on peut rattacher dans « Ajouter un contrat » (démo).
    static let attachableContracts: [String: Contract] = [
        "SAN-2026-0093": Contract(
            number: "SAN-2026-0093",
            product: "Assistance Santé Famille",
            kind: .sante,
            since: DemoClock.date(2026, 6, 1),
            validUntil: DemoClock.date(2027, 5, 31),
            beneficiaries: family,
            guarantees: [
                Guarantee(id: "g-san-1", title: "[Exemple] Hospitalisation à l'étranger et rapatriement",
                          summary: "Si vous êtes hospitalisé à l'étranger, nous organisons les soins et le retour.", isCovered: true),
            ],
            documents: [ContractDocument(id: "d-san-1", title: "Attestation d'assistance", kind: .attestation)],
            coveredEvents: [.illness, .bodilyInjury, .hospitalization],
            territories: [.morocco, .abroad],
            advisorPhone: advisorPhone,
            updatedAt: DemoClock.now
        ),
    ]

    static let assistanceInProgress = AssistanceRequest(
        reference: "2026-12-0481",
        kind: "Dépannage",
        createdAt: DemoClock.date(2026, 12, 9, 22, 21),
        estimatedArrival: DemoClock.date(2026, 12, 9, 23, 15),
        state: .inProgress
    )

    static let claimInProgress = ClaimFile(
        reference: "SIN-2026-12-0129",
        event: .hospitalization,
        beneficiaryName: "Salma Bennani",
        declaredAt: DemoClock.date(2026, 12, 7, 18, 5),
        state: .inProgress(step: 2, of: 3),
        steps: [
            ClaimStep(title: "Dossier reçu", date: DemoClock.date(2026, 12, 7, 18, 5), status: .done),
            ClaimStep(title: "Dossier en cours d'étude", date: DemoClock.date(2026, 12, 8, 9, 40), status: .current),
            ClaimStep(title: "Décision", date: nil, status: .upcoming),
        ],
        nextStep: "Décision de prise en charge",
        delay: "Réponse estimée sous 48 h",
        requestedDocument: RequestedDocument(
            what: "Le certificat d'hospitalisation",
            why: "Il confirme les dates d'entrée et de sortie de l'hôpital.",
            how: "Prenez-le en photo ou envoyez le PDF remis par l'hôpital."
        ),
        advisorMessage: AdvisorMessage(
            author: "Karima, chargée AFA",
            text: "Bonjour, j'ai bien reçu votre dossier. Il me manque seulement le certificat d'hospitalisation.",
            date: DemoClock.date(2026, 12, 8, 9, 42)
        ),
        documents: [],
        contractNumber: "VOY-2026-1127"
    )

    static let claimReimbursed = ClaimFile(
        reference: "SIN-2026-07-0052",
        event: .hospitalization,
        beneficiaryName: "Adam Bennani",
        declaredAt: DemoClock.date(2026, 7, 14, 10, 12),
        state: .reimbursed(amountMAD: 3450, on: DemoClock.date(2026, 7, 28)),
        steps: [
            ClaimStep(title: "Dossier reçu", date: DemoClock.date(2026, 7, 14, 10, 12), status: .done),
            ClaimStep(title: "Dossier en cours d'étude", date: DemoClock.date(2026, 7, 15, 11, 0), status: .done),
            ClaimStep(title: "Remboursé", date: DemoClock.date(2026, 7, 28, 16, 30), status: .done),
        ],
        nextStep: nil,
        delay: nil,
        requestedDocument: nil,
        advisorMessage: nil,
        documents: [ContractDocument(id: "d-sin-52", title: "Avis de remboursement", kind: .receipt)],
        contractNumber: "VOY-2026-1127"
    )

    static let claimRefused = ClaimFile(
        reference: "SIN-2026-04-0017",
        event: .illness,
        beneficiaryName: "Youssef Bennani",
        declaredAt: DemoClock.date(2026, 4, 2, 15, 20),
        state: .refused(reason: "Les soins ont eu lieu au Maroc. Votre contrat Voyage couvre seulement les voyages à l'étranger.",
                        on: DemoClock.date(2026, 4, 9)),
        steps: [
            ClaimStep(title: "Dossier reçu", date: DemoClock.date(2026, 4, 2, 15, 20), status: .done),
            ClaimStep(title: "Dossier en cours d'étude", date: DemoClock.date(2026, 4, 3, 10, 0), status: .done),
            ClaimStep(title: "Non pris en charge", date: DemoClock.date(2026, 4, 9, 11, 15), status: .done),
        ],
        nextStep: nil,
        delay: nil,
        requestedDocument: nil,
        advisorMessage: nil,
        documents: [ContractDocument(id: "d-sin-17", title: "Courrier de décision", kind: .letter)],
        contractNumber: "VOY-2026-1127"
    )

    static let pastAssistance = AssistanceRequest(
        reference: "2026-08-0213",
        kind: "Dépannage",
        createdAt: DemoClock.date(2026, 8, 3, 7, 50),
        estimatedArrival: DemoClock.date(2026, 8, 3, 8, 35),
        state: .done(at: DemoClock.date(2026, 8, 3, 8, 41))
    )

    static let news: [NewsItem] = [
        NewsItem(id: "n1", title: "[Exemple] Partir à l'étranger cet hiver : trois choses à vérifier",
                 summary: "Votre passeport, votre attestation de voyage et le numéro de l'assistance.",
                 date: DemoClock.date(2026, 12, 5), isRead: false),
        NewsItem(id: "n2", title: "[Exemple] Que faire en cas de panne sur l'autoroute ?",
                 summary: "Mettez-vous en sécurité derrière la glissière, puis appelez l'assistance.",
                 date: DemoClock.date(2026, 11, 20), isRead: true),
        NewsItem(id: "n3", title: "[Exemple] L'application AFA est disponible en arabe",
                 summary: "Changez la langue dans votre profil.",
                 date: DemoClock.date(2026, 11, 2), isRead: true),
    ]

    /// Questions fréquentes de l'onglet Aide. Réponses à valider par AFA.
    static let faq: [(question: String, answer: String)] = [
        ("Que se passe-t-il quand j'appuie sur SOS ?",
         "Vous choisissez : appeler l'assistance, être rappelé ou écrire dans le chat. L'application n'envoie rien au plateau : pendant l'appel, l'assistance vous envoie un SMS avec un lien pour partager votre position et suivre l'aide."),
        ("L'appel marche-t-il sans internet ?",
         "Oui. Le bouton Appeler utilise le réseau téléphonique, pas internet. Les numéros de cette page marchent aussi hors ligne."),
        ("Comment déclarer un sinistre pour un autre bénéficiaire ?",
         "Dans la déclaration, à la question « Pour qui ? », choisissez la personne parmi les bénéficiaires de vos contrats."),
        ("Mes réponses sont-elles envoyées pendant la déclaration ?",
         "Non. Rien n'est envoyé avant que vous touchiez « Confirmer et envoyer ». Vous pouvez modifier une réponse ou recommencer."),
        ("[Exemple] Combien de temps pour une réponse sur mon dossier ?",
         "[Exemple] Le délai s'affiche sur votre dossier. Il dépend de l'événement et des pièces reçues."),
    ]
}
