import SwiftUI

/// Menu de démo caché (appui long sur le titre « Accueil ») : bascule entre les scénarios de test.
struct DemoMenuView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Chaque scénario recharge des données fictives. Le compte reste celui de Youssef Bennani.")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.bottom, 8)
                    ForEach(DemoScenario.allCases) { scenario in
                        Button {
                            model.switchScenario(scenario)
                            dismiss()
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(LocalizedStringKey(scenario.title))
                                        .afaFont(.actionRow)
                                        .foregroundStyle(AFAColor.textPrimary)
                                    Text(LocalizedStringKey(scenario.need))
                                        .afaFont(.secondary)
                                        .foregroundStyle(AFAColor.textSecondary)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                if model.scenario == scenario {
                                    AFAIconView(icon: .checkCircle).foregroundStyle(AFAColor.accent)
                                }
                            }
                            .afaCard()
                        }
                        .buttonStyle(CardPressStyle())
                        .accessibilityAddTraits(model.scenario == scenario ? .isSelected : [])
                    }
                }
                .padding(AFASpacing.screen)
            }
            .background(AFAColor.background.ignoresSafeArea())
            .navigationTitle(Text("Menu de démo"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fermer") { dismiss() }
                }
            }
        }
    }
}

#Preview("Menu de démo") {
    DemoMenuView().environment(AppModel())
}
