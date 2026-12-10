import SwiftUI

@main
struct AFAApp: App {
    init() {
        AFAFont.registerFonts()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(.light) // Le thème sombre viendra plus tard.
        }
    }
}

enum AppTab: Hashable {
    case home, contracts, claims, help
}

struct RootView: View {
    @State private var tab: AppTab = .home
    @State private var showSOS = false

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch tab {
                case .home: HomeView()
                case .contracts: PlaceholderView(title: "Contrats")
                case .claims: PlaceholderView(title: "Sinistres")
                case .help: PlaceholderView(title: "Aide")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            AFATabBar(selection: $tab, onSOS: { showSOS = true })
                .padding(.horizontal, AFASpacing.screen)
                .padding(.bottom, 30)
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(AFAColor.background)
        .sheet(isPresented: $showSOS) {
            SOSSheet(contractNumber: MockData.contracts.first?.id)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(28)
        }
    }
}
