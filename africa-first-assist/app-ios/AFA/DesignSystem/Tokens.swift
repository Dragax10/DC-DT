import SwiftUI
import CoreText

// MARK: - Couleurs
// Valeurs relevées dans Figma « AFA app design », cadre « A · Accueil · haut de page-chosen » (1:466).

extension Color {
    init(hex: UInt32, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

enum AFAColor {
    static let background = Color(hex: 0xF5F6F8)
    static let surface = Color.white
    static let textPrimary = Color(hex: 0x1E2A36)      // 14,6:1 sur blanc
    static let textSecondary = Color(hex: 0x55606C)    // 6,4:1 sur blanc
    static let brand = Color(hex: 0x0275C9)            // Bleu AFA, 4,8:1 sur blanc
    static let navy = Color(hex: 0x1F4E80)
    static let sos = Color(hex: 0x981222)              // Réservé au SOS
    static let chip = Color(hex: 0xEEF0F3)             // Pilule Nouveautés, cercles d'icônes
    static let divider = Color(hex: 0xE4E7EB)
    static let newsImage = Color(hex: 0xE6F1FA)
    static let shadow = Color(hex: 0x0B2A45)

    // Carte contrat
    static let cardLabel = Color(hex: 0xD7E8FF)
    static let cardShadow = Color(hex: 0x152B6C)
    static let cardInfoFill = Color(hex: 0x06143D)
    static let cardInfoStroke = Color(hex: 0xC6DFFF)
}

// MARK: - Typographie : Inter uniquement

enum AFAFont {
    enum Weight: String {
        case regular = "Inter-Regular"
        case medium = "Inter-Medium"
        case semibold = "Inter-SemiBold"
        case bold = "Inter-Bold"
        case displayBold = "InterDisplay-Bold"
    }

    /// Police Inter qui suit Dynamic Type.
    static func inter(_ weight: Weight, _ size: CGFloat, relativeTo style: Font.TextStyle = .body) -> Font {
        .custom(weight.rawValue, size: size, relativeTo: style)
    }

    /// Enregistre les fichiers .ttf livrés dans l'app (pas besoin d'Info.plist).
    static func registerFonts() {
        let urls = Bundle.main.urls(forResourcesWithExtension: "ttf", subdirectory: nil) ?? []
        for url in urls {
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}

// MARK: - Mesures

enum AFASpacing {
    static let screen: CGFloat = 20
    static let section: CGFloat = 32
}
