import SwiftUI
import UIKit

@main
struct AFAApp: App {
    @State private var model = AppModel()

    init() {
        Self.configureNavigationBarAppearance()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(model)
                // Langue choisie dans le profil : textes, dates et sens de lecture (arabe de droite à gauche).
                .environment(\.locale, Locale(identifier: model.language.localeIdentifier))
                .environment(\.layoutDirection, model.language.isRightToLeft ? .rightToLeft : .leftToRight)
                .preferredColorScheme(model.theme.colorScheme)
                .tint(AFAColor.accent)
        }
    }

    /// Barre de navigation des écrans poussés : fond blanc, titres en Inter.
    private static func configureNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(named: "AFASurface")
        appearance.shadowColor = UIColor(named: "AFADivider")
        let title = UIColor(named: "AFATextPrimary") ?? .label
        if let font = UIFont(name: AFAFontName.semiBold, size: 17) {
            appearance.titleTextAttributes = [
                .font: UIFontMetrics(forTextStyle: .headline).scaledFont(for: font),
                .foregroundColor: title,
            ]
        }
        if let font = UIFont(name: AFAFontName.semiBold, size: 28) {
            appearance.largeTitleTextAttributes = [
                .font: UIFontMetrics(forTextStyle: .largeTitle).scaledFont(for: font),
                .foregroundColor: title,
            ]
        }
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
    }
}

extension ThemePreference {
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}
