import SwiftUI

/// Demande d'assistance (née d'un appel SOS) : heure d'arrivée estimée seulement, sans étapes (règle 4),
/// puis « Terminé ». Pas de compte à rebours.
struct AssistanceDetailView: View {
    let reference: String
    @Environment(AppModel.self) private var model
    @Environment(\.locale) private var locale

    private var request: AssistanceRequest? {
        if let current = model.assistance, current.reference == reference { return current }
        return model.pastAssistance.first { $0.reference == reference }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if let request {
                    card(request)
                    VStack(alignment: .leading, spacing: 4) {
                        InfoRow(label: "Référence", value: Text(verbatim: request.reference))
                        AFADivider()
                        InfoRow(label: "Demande reçue", value: Text(verbatim: "\(AFAFormat.shortDate(request.createdAt, locale: locale)) · \(AFAFormat.time(request.createdAt))"))
                    }
                    .afaCard()

                    if case .inProgress = request.state {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Votre aide n'arrive pas ?")
                                .afaFont(.sectionTitle)
                                .foregroundStyle(AFAColor.textPrimary)
                            Text("Appelez l'assistance : l'agent voit votre demande et vous donne des nouvelles.")
                                .afaFont(.body)
                                .foregroundStyle(AFAColor.textPrimary)
                                .fixedSize(horizontal: false, vertical: true)
                            CallAssistanceButton(kind: .secondary)
                        }
                        .afaCard()
                        DemoOnlyButton(title: "Démo : l'intervention est terminée") {
                            withAnimation { model.completeAssistance() }
                        }
                    } else {
                        Button("Retour à l'accueil") {
                            model.homePath = []
                            model.claimsPath = []
                            model.selectedTab = .home
                        }
                        .buttonStyle(.afaSecondary)
                    }
                } else {
                    MessageState(icon: .search, title: "Demande introuvable",
                                 message: "Ce lien n'est plus valable. Si vous avez encore besoin d'aide, appelez l'assistance.")
                }
            }
            .padding(AFASpacing.screen)
            .padding(.bottom, AFATabBar.reservedHeight)
        }
        .afaPushedScreen("Ma demande d'assistance")
    }

    private func card(_ request: AssistanceRequest) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    if case .done = request.state {
                        badge("Terminé", AFAColor.statusActive)
                    } else {
                        badge("En cours", AFAColor.accent)
                    }
                    Text(LocalizedStringKey(request.kind))
                        .afaFont(.screenTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                        .accessibilityAddTraits(.isHeader)
                }
                Spacer()
                Image("Icone3D-depannage").resizable().scaledToFit()
                    .frame(width: 80, height: 80)
                    .accessibilityHidden(true)
            }
            switch request.state {
            case .inProgress:
                Text("Arrivée estimée vers \(AFAFormat.time(request.estimatedArrival))")
                    .afaFont(.display)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                Text("Délai moyen, peut varier. Vous recevez une notification à l'arrivée.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            case .done(let at):
                Text("Terminé à \(AFAFormat.time(at))")
                    .afaFont(.display)
                    .foregroundStyle(AFAColor.textPrimary)
                Text("Merci de votre confiance. Si quelque chose ne va pas, appelez l'assistance.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .afaCard()
    }

    private func badge(_ text: LocalizedStringKey, _ color: Color) -> some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text(text).afaFont(.status).foregroundStyle(AFAColor.textSecondary)
        }
    }
}

#Preview("Demande en cours") {
    NavigationStack { AssistanceDetailView(reference: "2026-12-0481") }
        .environment({ let m = AppModel(); m.assistance = DemoData.assistanceInProgress; return m }())
}
