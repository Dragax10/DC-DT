import SwiftUI

/// Ajouter un contrat : rattacher un contrat existant avec son numéro.
/// Cas : rattaché, introuvable, déjà rattaché, hors ligne. On ne vend rien.
struct AddContractView: View {
    @Environment(AppModel.self) private var model
    @State private var number = ""
    @State private var state: AttachState = .editing
    @FocusState private var focused: Bool

    enum AttachState: Equatable {
        case editing, checking, done(AttachResult), failed(ServiceError)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Rattachez un contrat que vous avez déjà")
                    .afaFont(.screenTitle)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
                Text("Saisissez le numéro inscrit sur votre attestation. Nous retrouvons le reste.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)

                VStack(alignment: .leading, spacing: 8) {
                    Text("N° de contrat")
                        .afaFont(.status)
                        .foregroundStyle(AFAColor.textSecondary)
                    TextField(text: $number) { Text(verbatim: "SAN-2026-0093") }
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .focused($focused)
                        .afaFont(.actionRow)
                        .padding(.horizontal, 16)
                        .frame(minHeight: 56)
                        .background(AFAColor.surface, in: RoundedRectangle(cornerRadius: AFARadius.field, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: AFARadius.field).strokeBorder(focused ? AFAColor.accent : AFAColor.divider, lineWidth: focused ? 2 : 1))
                        .environment(\.layoutDirection, .leftToRight)
                        .onSubmit { Task { await attach() } }
                    Text("Démo : essayez SAN-2026-0093, AUTO-2026-0481 ou un autre numéro.")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                }

                Button {
                    Task { await attach() }
                } label: {
                    if state == .checking {
                        HStack(spacing: 10) { ProgressView().tint(.white); Text("Vérification…") }
                    } else {
                        Text("Rattacher ce contrat")
                    }
                }
                .buttonStyle(.afaPrimary)
                .disabled(number.trimmingCharacters(in: .whitespaces).count < 5 || state == .checking)

                result
            }
            .padding(AFASpacing.screen)
            .padding(.bottom, AFATabBar.reservedHeight)
        }
        .afaPushedScreen("Ajouter un contrat")
    }

    @ViewBuilder private var result: some View {
        switch state {
        case .done(.attached(let contract)):
            VStack(alignment: .leading, spacing: 12) {
                Label {
                    Text("Contrat rattaché")
                } icon: {
                    AFAIconView(icon: .checkCircle).foregroundStyle(AFAColor.statusActive)
                }
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
                ContractCard(contract: contract) {
                    model.open(.contractDetail(contract.number), in: model.selectedTab)
                }
            }
        case .done(.alreadyAttached(let contract)):
            VStack(alignment: .leading, spacing: 12) {
                Text("Ce contrat est déjà dans votre espace.")
                    .afaFont(.bodyStrong)
                    .foregroundStyle(AFAColor.textPrimary)
                ContractCard(contract: contract) {
                    model.open(.contractDetail(contract.number), in: model.selectedTab)
                }
            }
        case .done(.notFound):
            VStack(alignment: .leading, spacing: 12) {
                Text("Nous ne trouvons pas ce numéro")
                    .afaFont(.sectionTitle)
                    .foregroundStyle(AFAColor.textPrimary)
                Text("Vérifiez-le sur votre attestation : il ressemble à AUTO-2026-0481. Votre conseiller peut aussi le retrouver pour vous.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                CallAssistanceButton(title: "Appeler mon conseiller", kind: .secondary, phone: DemoData.advisorPhone)
            }
            .afaCard()
        case .failed(let error):
            VStack(alignment: .leading, spacing: 12) {
                Text(error == .offline ? LocalizedStringKey("Vous êtes hors ligne") : LocalizedStringKey("La vérification n'a pas abouti"))
                    .afaFont(.sectionTitle)
                    .foregroundStyle(AFAColor.textPrimary)
                Text("Votre saisie est gardée. Réessayez quand le réseau revient.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
                Button("Réessayer") { Task { await attach() } }
                    .buttonStyle(.afaSecondary)
            }
            .afaCard()
        case .editing, .checking:
            EmptyView()
        }
    }

    private func attach() async {
        focused = false
        state = .checking
        do {
            let result = try await model.services.contracts.attach(number: number, existing: model.allContracts)
            if case .attached(let contract) = result { model.addAttachedContract(contract) }
            state = .done(result)
        } catch {
            state = .failed(error as? ServiceError ?? .server)
        }
    }
}

#Preview("Ajouter un contrat") {
    NavigationStack { AddContractView() }
        .environment(AppModel())
}
