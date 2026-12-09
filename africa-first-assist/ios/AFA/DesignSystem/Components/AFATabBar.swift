import SwiftUI

/// Barre de navigation flottante façon Lemonade.
/// Pilule blanche à 20 pt des bords ; Accueil · Contrats · SOS · Sinistres · Aide ;
/// icône et libellé pour chaque onglet ; SOS rouge au centre, qui dépasse de 20 pt.
struct AFATabBar: View {
    @Binding var selection: AppTab
    var onSOS: () -> Void

    static let pillHeight: CGFloat = 72
    static let sosDiameter: CGFloat = 64
    static let sosOverhang: CGFloat = 20
    /// Hauteur totale réservée sous le contenu (pilule + dépassement du SOS + marge basse).
    static let reservedHeight: CGFloat = pillHeight + sosOverhang + 8

    var body: some View {
        HStack(spacing: 0) {
            item(.home)
            item(.contracts)
            SOSTabButton(action: onSOS)
                .frame(width: Self.sosDiameter + 12)
            item(.claims)
            item(.help)
        }
        .padding(.horizontal, 6)
        .frame(height: Self.pillHeight)
        .background(AFAColor.surface, in: Capsule())
        .overlay(Capsule().strokeBorder(AFAColor.divider.opacity(0.6), lineWidth: 0.5))
        .afaCardShadow()
        .padding(.horizontal, AFASpacing.screen)
        .padding(.bottom, 4)
        // La pilule garde une taille stable ; aux très grandes tailles, iOS montre le libellé agrandi à l'appui long.
        .dynamicTypeSize(...DynamicTypeSize.xLarge)
    }

    private func item(_ tab: AppTab) -> some View {
        let isSelected = selection == tab
        return Button {
            selection = tab
        } label: {
            VStack(spacing: 2) {
                AFAIconView(icon: tab.icon, size: 24, scalesWithText: false)
                Text(tab.title)
                    .afaFont(.tab)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                Capsule()
                    .fill(isSelected ? AFAColor.accent : Color.clear)
                    .frame(width: 28, height: 4)
                    .padding(.top, 2)
            }
            .foregroundStyle(isSelected ? AFAColor.accent : AFAColor.textSecondary)
            .frame(maxWidth: .infinity, minHeight: 60)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(tab.title))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .accessibilityShowsLargeContentViewer {
            AFAIconView(icon: tab.icon)
            Text(tab.title)
        }
    }
}

/// Bouton SOS de la barre : cercle de 64 pt, rouge #981222, « SOS » blanc gras, anneau clair.
/// Ne se retourne pas en arabe. VoiceOver : « SOS, appeler l'assistance ».
struct SOSTabButton: View {
    var diameter: CGFloat = AFATabBar.sosDiameter
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(verbatim: "SOS")
                .font(.custom(AFAFontName.bold, fixedSize: 18))
                .tracking(0.5)
                .foregroundStyle(.white)
                .frame(width: diameter, height: diameter)
                .background(AFAColor.sos, in: Circle())
                .overlay(Circle().strokeBorder(AFAColor.sosRing, lineWidth: 4))
                .shadow(color: AFAColor.sos.opacity(0.35), radius: 10, x: 0, y: 6)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .offset(y: -((AFATabBar.pillHeight - diameter) / 2 + AFATabBar.sosOverhang))
        .accessibilityLabel(Text("SOS, appeler l'assistance"))
        .accessibilityAddTraits(.isButton)
        .environment(\.layoutDirection, .leftToRight)
    }
}

extension AppTab {
    var title: LocalizedStringKey {
        switch self {
        case .home: return "Accueil"
        case .contracts: return "Contrats"
        case .claims: return "Sinistres"
        case .help: return "Aide"
        }
    }

    var icon: AFAIcon {
        switch self {
        case .home: return .home
        case .contracts: return .receiptLong
        case .claims: return .assignment
        case .help: return .support
        }
    }
}

#Preview("Barre de navigation · tous les onglets") {
    struct Demo: View {
        @State var tabs: [AppTab] = [.home, .contracts, .claims, .help]
        var body: some View {
            VStack(spacing: 48) {
                ForEach(tabs, id: \.self) { tab in
                    AFATabBar(selection: .constant(tab), onSOS: {})
                }
            }
            .padding(.vertical, 40)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AFAColor.background)
        }
    }
    return Demo()
}

#Preview("Barre · arabe, sombre") {
    AFATabBar(selection: .constant(.contracts), onSOS: {})
        .padding(.vertical, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AFAColor.background)
        .environment(\.layoutDirection, .rightToLeft)
        .environment(\.locale, Locale(identifier: "ar_MA"))
        .preferredColorScheme(.dark)
}
