import SwiftUI

// Écran « A · Accueil · haut de page-chosen » (Figma AFA app design, 1:466)

struct HomeView: View {
    var firstName = MockData.firstName
    var contracts = MockData.contracts
    var news = MockData.news

    var body: some View {
        VStack(spacing: 0) {
            HomeHeader(firstName: firstName)

            ScrollView {
                VStack(alignment: .leading, spacing: AFASpacing.section) {
                    contractsCarousel
                    actionsSection
                    newsSection
                }
                .padding(.top, 20)
                .padding(.bottom, 150) // place pour la barre flottante
            }
            .scrollIndicators(.hidden)
            .background(AFAColor.background)
        }
    }

    // Carte(s) contrat. Plusieurs contrats : défilement horizontal, une carte à la fois.
    private var contractsCarousel: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 12) {
                ForEach(contracts) { contract in
                    ContractCard(contract: contract)
                        .containerRelativeFrame(.horizontal)
                }
            }
            .scrollTargetLayout()
        }
        .contentMargins(.horizontal, AFASpacing.screen, for: .scrollContent)
        .scrollTargetBehavior(.viewAligned)
        .scrollIndicators(.hidden)
        .scrollClipDisabled()
        .scrollDisabled(contracts.count < 2)
    }

    private var actionsSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionTitle("Mes actions")
            ActionList(items: [
                .init(title: "Déclarer un dossier", symbol: "square.and.pencil"),
                .init(title: "Historique des sinistres", symbol: "clock.arrow.circlepath"),
                .init(title: "Ajouter un contrat", symbol: "plus", style: .primary)
            ])
        }
        .padding(.horizontal, AFASpacing.screen)
    }

    private var newsSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionTitle("Nouveautés")
                .padding(.horizontal, AFASpacing.screen)
            ScrollView(.horizontal) {
                HStack(spacing: 16) {
                    ForEach(news) { NewsCard(item: $0) }
                }
                .scrollTargetLayout()
            }
            .contentMargins(.horizontal, AFASpacing.screen, for: .scrollContent)
            .scrollTargetBehavior(.viewAligned)
            .scrollIndicators(.hidden)
            .scrollClipDisabled()
        }
    }
}

// MARK: - En-tête : « Bonjour, prénom » + pilule Nouveautés

struct HomeHeader: View {
    let firstName: String

    var body: some View {
        HStack {
            Text("Bonjour, \(firstName)")
                .textCase(.uppercase)
                .font(AFAFont.inter(.bold, 14, relativeTo: .subheadline))
                .tracking(0.56)
                .foregroundStyle(.black)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 12)
            Button {
                // Ouvrira la liste des nouveautés.
            } label: {
                HStack(spacing: 6) {
                    Image("DiamondBlue")
                        .resizable()
                        .frame(width: 20, height: 18)
                        .accessibilityHidden(true)
                    Text("Nouveautés")
                        .font(AFAFont.inter(.semibold, 14, relativeTo: .subheadline))
                        .foregroundStyle(AFAColor.textPrimary)
                }
                .padding(.leading, 12)
                .padding(.trailing, 14)
                .frame(minHeight: 40)
                .background(Capsule().fill(AFAColor.chip))
                .frame(minHeight: 48) // cible tactile
                .contentShape(Capsule())
            }
            .buttonStyle(PressScaleStyle())
        }
        .padding(.horizontal, AFASpacing.screen)
        .frame(minHeight: 56)
        .padding(.bottom, 11)
        .background(AFAColor.surface.ignoresSafeArea(edges: .top))
    }
}

// MARK: - Titre de section

struct SectionTitle: View {
    let text: String
    init(_ text: String) { self.text = text }

    var body: some View {
        Text(text)
            .font(AFAFont.inter(.semibold, 20, relativeTo: .title3))
            .foregroundStyle(AFAColor.textPrimary)
            .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
            .accessibilityAddTraits(.isHeader)
    }
}

#Preview {
    RootView()
}
