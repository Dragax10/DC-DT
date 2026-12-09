import SwiftUI

/// Nouveautés : actualités AFA (contenu inventé marqué « [Exemple] »).
/// Le point « non lu » de l'en-tête disparaît après la visite.
struct NewsListView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        ScrollView {
            VStack(spacing: AFASpacing.betweenCards) {
                switch model.news {
                case .idle, .loading:
                    LoadingCards(count: 2, height: 280)
                case .failed(let error):
                    ErrorState(error: error, onRetry: { Task { await model.loadNews() } })
                case .loaded(let items):
                    if items.isEmpty {
                        MessageState(icon: .campaign, title: "Pas de nouveauté pour l'instant")
                    } else {
                        ForEach(items) { NewsCard(item: $0) }
                    }
                }
            }
            .padding(AFASpacing.screen)
            .padding(.bottom, AFATabBar.reservedHeight)
        }
        .afaPushedScreen("Nouveautés")
        .onDisappear { model.markAllNewsRead() }
    }
}

#Preview("Nouveautés") {
    NavigationStack { NewsListView() }
        .environment({ let m = AppModel(); m.news = .loaded(DemoData.news); return m }())
}
