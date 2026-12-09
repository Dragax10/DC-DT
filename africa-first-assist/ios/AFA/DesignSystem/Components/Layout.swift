import SwiftUI

/// En-tête de section : « Mes contrats » + lien éventuel (« DÉCLARER UN SINISTRE »).
struct SectionHeader: View {
    let title: LocalizedStringKey
    var linkTitle: LocalizedStringKey?
    var linkAction: (() -> Void)?

    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        let layout = typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 4))
            : AnyLayout(HStackLayout(alignment: .center))
        layout {
            Text(title)
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            if !typeSize.isAccessibilitySize { Spacer(minLength: 8) }
            if let linkTitle, let linkAction {
                Button(action: linkAction) { Text(linkTitle) }
                    .buttonStyle(AFALinkButtonStyle(onBackground: true, caps: true))
            }
        }
        .frame(minHeight: 48)
    }
}

/// En-tête blanc fixe des écrans principaux : profil à gauche, « Nouveautés » et « ? » à droite,
/// titre centré dessous. Un filet apparaît quand le contenu défile.
struct ScreenHeader: View {
    let title: LocalizedStringKey
    var showsUnreadNews = false
    var showsDivider = false
    var onProfile: () -> Void
    var onNews: () -> Void
    var onHelp: () -> Void
    /// Appui long sur le titre : menu de démo caché (Accueil seulement).
    var onTitleLongPress: (() -> Void)?

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 4) {
                Button(action: onProfile) {
                    AFAIconView(icon: .accountCircle, size: 32, scalesWithText: false)
                        .foregroundStyle(AFAColor.textPrimary)
                        .frame(width: 48, height: 48)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("Mon profil"))

                Spacer()

                Button(action: onNews) {
                    HStack(spacing: 6) {
                        AFAIconView(icon: .campaign, size: 20, scalesWithText: false)
                        Text("Nouveautés").afaFont(.status)
                    }
                    .foregroundStyle(AFAColor.textPrimary)
                    .padding(.horizontal, 14)
                    .frame(height: 40)
                    .background(AFAColor.surfaceMuted, in: Capsule())
                    .overlay(alignment: .topTrailing) {
                        if showsUnreadNews {
                            Circle()
                                .fill(AFAColor.accent)
                                .frame(width: 10, height: 10)
                                .overlay(Circle().strokeBorder(AFAColor.surface, lineWidth: 2))
                                .offset(x: 2, y: -2)
                        }
                    }
                    .frame(minHeight: 48)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("Nouveautés"))
                .accessibilityValue(showsUnreadNews ? Text("Non lu") : Text(verbatim: ""))

                Button(action: onHelp) {
                    AFAIconView(icon: .help, size: 32, scalesWithText: false)
                        .foregroundStyle(AFAColor.textPrimary)
                        .frame(width: 48, height: 48)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("Aide"))
            }
            .padding(.horizontal, 12)
            .dynamicTypeSize(...DynamicTypeSize.xxLarge)

            titleView
                .padding(.top, 2)
                .padding(.bottom, 12)
                .padding(.horizontal, AFASpacing.screen)

            Rectangle()
                .fill(AFAColor.divider)
                .frame(height: 1)
                .opacity(showsDivider ? 1 : 0)
        }
        .background(AFAColor.surface.ignoresSafeArea(edges: .top))
    }

    @ViewBuilder private var titleView: some View {
        let text = Text(title)
            .afaFont(.screenTitle)
            .foregroundStyle(AFAColor.textPrimary)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .accessibilityAddTraits(.isHeader)
        if let onTitleLongPress {
            text
                .contentShape(Rectangle())
                .onLongPressGesture(minimumDuration: 0.8, perform: onTitleLongPress)
                .accessibilityAction(named: Text("Menu de démo"), onTitleLongPress)
        } else {
            text
        }
    }
}

/// Ligne libellé / valeur.
struct InfoRow: View {
    let label: LocalizedStringKey
    let value: Text
    var trailing: AnyView?

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
                value
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)
            if let trailing { trailing }
        }
        .padding(.vertical, 6)
    }
}

/// Filet horizontal.
struct AFADivider: View {
    var body: some View {
        Rectangle().fill(AFAColor.divider).frame(height: 1)
    }
}

/// Défilement standard des écrans principaux : marges 20, espace pour la barre flottante.
struct ScreenScroll<Content: View>: View {
    var onScrollOffsetChange: ((Bool) -> Void)?
    let content: Content

    init(onScrollOffsetChange: ((Bool) -> Void)? = nil, @ViewBuilder content: () -> Content) {
        self.onScrollOffsetChange = onScrollOffsetChange
        self.content = content()
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                content
            }
            .padding(.horizontal, AFASpacing.screen)
            .padding(.top, 20)
            .padding(.bottom, AFATabBar.reservedHeight + 24)
            .background(
                GeometryReader { geo in
                    Color.clear.preference(key: ScrollOffsetKey.self, value: geo.frame(in: .named("scroll")).minY)
                }
            )
        }
        .coordinateSpace(name: "scroll")
        .onPreferenceChange(ScrollOffsetKey.self) { y in onScrollOffsetChange?(y < -4) }
        .scrollIndicators(.hidden)
        .background(AFAColor.background)
    }
}

struct ScrollOffsetKey: PreferenceKey {
    static let defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = nextValue() }
}

#Preview("En-tête") {
    VStack(spacing: 0) {
        ScreenHeader(title: "Accueil", showsUnreadNews: true, onProfile: {}, onNews: {}, onHelp: {})
        SectionHeader(title: "Mes contrats", linkTitle: "DÉCLARER UN SINISTRE", linkAction: {})
            .padding(20)
        Spacer()
    }
    .background(AFAColor.background)
}
