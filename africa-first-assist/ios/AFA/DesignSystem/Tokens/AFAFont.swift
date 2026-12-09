import SwiftUI

/// Typographie AFA : Inter uniquement, déclarée dans Info.plist (UIAppFonts).
/// Chaque style suit Dynamic Type grâce à `relativeTo:`. Aucun texte sous 14 pt.
/// En arabe, iOS bascule automatiquement sur la police système arabe (Inter n'a pas de glyphes arabes).
enum AFATextStyle: CaseIterable {
    /// 28 SemiBold, −1,5 % : « Accueil », « Mes contrats »
    case screenTitle
    /// 22 SemiBold, −1,5 % : nom du produit
    case cardTitle
    /// 20 SemiBold : « Mes contrats », « Plus d'actions »
    case sectionTitle
    /// 17 Medium : lignes de liste
    case actionRow
    /// 16 Regular : texte courant
    case body
    /// 16 SemiBold : texte courant appuyé
    case bodyStrong
    /// 14 Regular : dates, détails
    case secondary
    /// 14 SemiBold : pastilles de statut
    case status
    /// 14 Medium : libellés de la barre
    case tab
    /// 14 Bold, majuscules : « DÉCLARER UN SINISTRE »
    case capsLink
    /// 32 Bold : date en grand sur la carte holographique
    case display

    var size: CGFloat {
        switch self {
        case .screenTitle: return 28
        case .cardTitle: return 22
        case .sectionTitle: return 20
        case .actionRow: return 17
        case .body, .bodyStrong: return 16
        case .secondary, .status, .tab, .capsLink: return 14
        case .display: return 32
        }
    }

    var fontName: String {
        switch self {
        case .screenTitle, .cardTitle, .sectionTitle, .bodyStrong, .status: return AFAFontName.semiBold
        case .actionRow, .tab: return AFAFontName.medium
        case .body, .secondary: return AFAFontName.regular
        case .capsLink, .display: return AFAFontName.bold
        }
    }

    var relativeTo: Font.TextStyle {
        switch self {
        case .screenTitle: return .title
        case .cardTitle: return .title2
        case .sectionTitle: return .title3
        case .actionRow: return .headline
        case .body, .bodyStrong: return .body
        case .secondary, .status, .tab, .capsLink: return .subheadline
        case .display: return .largeTitle
        }
    }

    /// Interlettrage en points (−1,5 % de la taille pour les titres).
    var tracking: CGFloat {
        switch self {
        case .screenTitle, .cardTitle, .display: return -0.015 * size
        case .capsLink: return 0.3
        default: return 0
        }
    }

    var font: Font { .custom(fontName, size: size, relativeTo: relativeTo) }
}

enum AFAFontName {
    static let regular = "Inter-Regular"
    static let medium = "Inter-Medium"
    static let semiBold = "Inter-SemiBold"
    static let bold = "Inter-Bold"
    static let symbols = "MaterialSymbolsRounded-Regular"
}

extension View {
    /// Applique un style de texte AFA (police, taille dynamique, interlettrage).
    func afaFont(_ style: AFATextStyle) -> some View {
        font(style.font).tracking(style.tracking)
    }
}

extension Font {
    static func afa(_ style: AFATextStyle) -> Font { style.font }
}

#Preview("Typographie") {
    ScrollView {
        VStack(alignment: .leading, spacing: 12) {
            Text("Accueil").afaFont(.screenTitle)
            Text("Assistance Auto").afaFont(.cardTitle)
            Text("Mes contrats").afaFont(.sectionTitle)
            Text("Ajouter un contrat").afaFont(.actionRow)
            Text("Rien n'est envoyé avant votre confirmation.").afaFont(.body)
            Text("Valable jusqu'au 28/02/2027").afaFont(.secondary)
            Text("Actif").afaFont(.status)
            Text("DÉCLARER UN SINISTRE").afaFont(.capsLink)
            Text("28 février 2027").afaFont(.display)
        }
        .foregroundStyle(AFAColor.textPrimary)
        .padding(20)
    }
}
