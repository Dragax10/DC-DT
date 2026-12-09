import SwiftUI
import UIKit

/// Racine : quatre onglets avec leur pile de navigation, la barre flottante,
/// la couche SOS, le chat de déclaration, le toaster et le menu de démo.
struct RootView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        @Bindable var model = model
        ZStack {
            tab(.home) { HomeView() }
            tab(.contracts) { ContractsTab() }
            tab(.claims) { ClaimsTab() }
            tab(.help) { HelpTab() }
        }
        .overlay(alignment: .bottom) {
            AFATabBar(selection: $model.selectedTab) {
                model.isSOSSheetPresented = true
            }
        }
        .overlay(alignment: .top) { toastLayer }
        .sosFlow(isPresented: $model.isSOSSheetPresented)
        .fullScreenCover(isPresented: $model.isDeclarationPresented) {
            DeclarationView()
                .environment(model)
                .environment(\.locale, Locale(identifier: model.language.localeIdentifier))
                .environment(\.layoutDirection, model.language.isRightToLeft ? .rightToLeft : .leftToRight)
                .preferredColorScheme(model.theme.colorScheme)
        }
        .sheet(isPresented: $model.isDemoMenuPresented) {
            DemoMenuView()
        }
        .task { await model.reloadAll() }
    }

    /// Garde chaque onglet en mémoire (sa pile et son défilement) et n'affiche que l'onglet choisi.
    @ViewBuilder
    private func tab<Content: View>(_ tab: AppTab, @ViewBuilder content: () -> Content) -> some View {
        let selected = model.selectedTab == tab
        content()
            .opacity(selected ? 1 : 0)
            .allowsHitTesting(selected)
            .accessibilityHidden(!selected)
    }

    @ViewBuilder private var toastLayer: some View {
        if let toast = model.toast {
            AFAToast(kind: toast.kind, message: LocalizedStringKey(toast.message), onClose: {
                withAnimation { model.toast = nil }
            })
            .padding(.horizontal, AFASpacing.screen)
            .padding(.top, 8)
            .transition(.move(edge: .top).combined(with: .opacity))
            .id(toast.id)
            .task(id: toast.id) {
                // Disparaît seule après 4 s ; reste à l'écran tant que VoiceOver est actif.
                guard !UIAccessibility.isVoiceOverRunning else { return }
                try? await Task.sleep(nanoseconds: 4_000_000_000)
                if model.toast?.id == toast.id {
                    withAnimation { model.toast = nil }
                }
            }
        }
    }
}

/// Pile de navigation d'un onglet. Les écrans poussés gardent la barre flottante.
struct TabStack<Root: View>: View {
    @Binding var path: [Route]
    @ViewBuilder var root: Root

    var body: some View {
        NavigationStack(path: $path) {
            root
                .toolbar(.hidden, for: .navigationBar)
                .navigationDestination(for: Route.self) { route in
                    RouteView(route: route)
                }
        }
    }
}

/// Associe une route à son écran.
struct RouteView: View {
    let route: Route

    var body: some View {
        switch route {
        case .contractDetail(let number): ContractDetailView(number: number)
        case .addContract: AddContractView()
        case .renewal(let number): RenewalView(number: number)
        case .claimDetail(let reference): ClaimDetailView(reference: reference)
        case .assistanceDetail(let reference): AssistanceDetailView(reference: reference)
        case .news: NewsListView()
        case .profile: ProfileView()
        }
    }
}

extension View {
    /// Style commun des écrans poussés : fond gris, titre en ligne, espace pour la barre flottante.
    func afaPushedScreen(_ title: LocalizedStringKey) -> some View {
        self
            .background(AFAColor.background.ignoresSafeArea())
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(AFAColor.surface, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
    }
}

/// Copie un numéro et le confirme par un toaster.
@MainActor
func copyToPasteboard(_ text: String, model: AppModel) {
    UIPasteboard.general.string = text
    model.showToast(.info, "**Numéro copié.**")
}
