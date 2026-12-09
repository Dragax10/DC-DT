import SwiftUI

/// Espacements, rayons et ombres AFA (direction Lemonade).
enum AFASpacing {
    /// Marges d'écran
    static let screen: CGFloat = 20
    /// Entre deux cartes
    static let betweenCards: CGFloat = 16
    /// Entre deux sections
    static let betweenSections: CGFloat = 32
    /// Intérieur d'une carte
    static let cardPadding: CGFloat = 20
    /// Cible tactile minimale (standards : 48 × 48)
    static let minTouch: CGFloat = 48
}

enum AFARadius {
    static let card: CGFloat = 22
    static let largeCard: CGFloat = 24
    static let field: CGFloat = 14
}

extension View {
    /// Ombre douce des cartes : noir 6 %, flou 24, décalage y 8.
    /// Le rayon SwiftUI correspond à la moitié du flou Figma.
    func afaCardShadow() -> some View {
        shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 8)
    }

    /// Carte blanche Lemonade : fond `surface`, coins arrondis, ombre douce.
    /// Appliquer sur la carte elle-même, jamais sur un conteneur qui coupe (pas de `clipped()` autour).
    func afaCard(padding: CGFloat? = AFASpacing.cardPadding, radius: CGFloat = AFARadius.card) -> some View {
        self
            .padding(padding ?? 0)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AFAColor.surface, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
            .afaCardShadow()
    }
}
