import SwiftUI

/// Couleurs AFA. Les valeurs (clair et sombre) vivent dans Assets.xcassets/Colors,
/// générées par Scripts/generate_assets.py. Contrastes vérifiés : voir README.
///
/// Règle absolue : `sos` sert uniquement au SOS. Jamais pour une erreur, un badge ou une alerte.
enum AFAColor {
    /// Fond des écrans. #F5F6F8 / #0D141C
    static let background = Color("AFABackground")
    /// Cartes, barre de navigation, en-tête. #FFFFFF / #18222D
    static let surface = Color("AFASurface")
    /// Cercles d'icône gris, champs. #EEF0F3 / #243140
    static let surfaceMuted = Color("AFASurfaceMuted")
    /// Titres et texte. 14,6:1 / 14,7:1
    static let textPrimary = Color("AFATextPrimary")
    /// Texte secondaire. 6,4:1 / 7,5:1
    static let textSecondary = Color("AFATextSecondary")
    /// Fond des boutons principaux. Reste #0275C9 en sombre, texte blanc (4,8:1).
    static let brand = Color("AFABrand")
    /// Liens, onglet actif, accents sur une carte. #0275C9 / #4DB3E6
    static let accent = Color("AFAAccent")
    /// Liens posés directement sur le fond gris. #026FBE / #4DB3E6
    static let accentOnBackground = Color("AFAAccentOnBackground")
    /// Toaster urgent, détails. #1F4E80
    static let navy = Color("AFANavy")
    /// SOS seulement. #981222
    static let sos = Color("AFASOS")
    /// Anneau autour du bouton SOS. Blanc / clair en sombre.
    static let sosRing = Color("AFASOSRing")
    /// Point « Actif » (élément non textuel, ≥ 3:1).
    static let statusActive = Color("AFAStatusActive")
    /// Point « Expiré ».
    static let statusExpired = Color("AFAStatusExpired")
    /// Pastille « Expire bientôt » : texte et fond (5,4:1 / 9,3:1).
    static let warnText = Color("AFAWarnText")
    static let warnBackground = Color("AFAWarnBackground")
    /// Filets.
    static let divider = Color("AFADivider")
}
