import Foundation

struct Contract: Identifiable, Hashable {
    let id: String          // Numéro du contrat
    let product: String
    let startDate: String
    let endDate: String
    let beneficiaries: Int
}

struct NewsItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let summary: String
    let date: String
}

enum AFAConfig {
    // À confirmer par AFA : numéro du plateau d'assistance. Valeur fictive pour le prototype.
    static let assistancePhone = "+212500000000"
}

enum MockData {
    static let firstName = "Sanaa"

    static let contracts: [Contract] = [
        Contract(id: "AUTO-2026-0481", product: "Assistance Auto",
                 startDate: "01/03/2026", endDate: "28/02/2027", beneficiaries: 3)
    ]

    static let news: [NewsItem] = [
        NewsItem(title: "[Exemple] Bien préparer un départ à l’étranger",
                 summary: "Les documents à emporter avec vous.", date: "05/12/2026"),
        NewsItem(title: "[Exemple] Panne sur la route : les bons réflexes",
                 summary: "Que faire en attendant l’assistance.", date: "28/11/2026")
    ]
}
