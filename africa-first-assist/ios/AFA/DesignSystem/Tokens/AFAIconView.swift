import SwiftUI

/// Icône Material Symbols Rounded (24 pt, poids 400).
/// Décorative par défaut : masquée à VoiceOver. Pour une icône seule (bouton sans texte),
/// donner un `accessibilityLabel` au bouton qui la contient.
struct AFAIconView: View {
    let icon: AFAIcon
    var size: CGFloat = 24
    /// Si vrai, l'icône suit Dynamic Type. Désactivé dans la barre d'onglets pour garder la pilule stable.
    var scalesWithText: Bool = true

    var body: some View {
        Text(verbatim: icon.glyph)
            .font(scalesWithText
                  ? .custom(AFAFontName.symbols, size: size, relativeTo: .body)
                  : .custom(AFAFontName.symbols, fixedSize: size))
            .frame(minWidth: size, minHeight: size)
            .flipsForRightToLeftLayoutDirection(icon.flipsInRightToLeft)
            .accessibilityHidden(true)
    }
}

#Preview("Icônes") {
    let columns = [GridItem(.adaptive(minimum: 64))]
    ScrollView {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(AFAIcon.allCases, id: \.self) { icon in
                VStack(spacing: 4) {
                    AFAIconView(icon: icon)
                    Text(verbatim: icon.rawValue).font(.system(size: 9)).lineLimit(1)
                }
            }
        }
        .padding()
    }
}
