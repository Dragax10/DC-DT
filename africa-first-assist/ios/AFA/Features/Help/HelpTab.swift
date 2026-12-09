import SwiftUI

/// Onglet Aide : numéros de l'assistance et des secours (Maroc et étranger), qui marchent hors ligne ;
/// questions fréquentes ; contact du conseiller. Tout le contenu est local à l'app.
struct HelpTab: View {
    @Environment(AppModel.self) private var model
    @State private var scrolled = false

    var body: some View {
        @Bindable var model = model
        TabStack(path: $model.helpPath) {
            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Aide",
                    showsUnreadNews: model.hasUnreadNews,
                    showsDivider: scrolled,
                    onProfile: { model.helpPath.append(.profile) },
                    onNews: { model.helpPath.append(.news) },
                    onHelp: {}
                )
                ScreenScroll(onScrollOffsetChange: { scrolled = $0 }) {
                    HelpContent()
                }
            }
            .background(AFAColor.background.ignoresSafeArea())
        }
    }
}

struct HelpContent: View {
    @Environment(AppModel.self) private var model

    struct Number: Identifiable {
        let id = UUID()
        let title: LocalizedStringKey
        let detail: LocalizedStringKey
        let phone: PhoneNumber
    }

    private let assistance: [Number] = [
        Number(title: "Assistance AFA, au Maroc", detail: "24 h/24, 7 j/7", phone: DemoData.assistancePhone),
        Number(title: "Assistance AFA, depuis l'étranger", detail: "Format international", phone: DemoData.assistancePhoneFromAbroad),
    ]

    private let emergencies: [Number] = [
        Number(title: "Ambulance et pompiers", detail: "Maroc", phone: PhoneNumber(display: "15", dial: "15")),
        Number(title: "Police", detail: "Maroc, en ville", phone: PhoneNumber(display: "19", dial: "19")),
        Number(title: "Gendarmerie royale", detail: "Maroc, sur la route", phone: PhoneNumber(display: "177", dial: "177")),
        Number(title: "Urgences", detail: "Union européenne et de nombreux pays", phone: PhoneNumber(display: "112", dial: "112")),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 8) {
                AFAIconView(icon: .wifiOff, size: 20).foregroundStyle(AFAColor.textSecondary)
                Text("Ces numéros marchent sans internet.")
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
            }
            .padding(.bottom, 16)

            SectionHeader(title: "Appeler l'assistance").padding(.bottom, 8)
            numbersCard(assistance)
                .padding(.bottom, AFASpacing.betweenSections)

            SectionHeader(title: "Numéros des secours").padding(.bottom, 8)
            numbersCard(emergencies)
                .padding(.bottom, AFASpacing.betweenSections)

            SectionHeader(title: "Votre conseiller").padding(.bottom, 8)
            VStack(alignment: .leading, spacing: 12) {
                Text("Pour vos contrats, un renouvellement ou une question sur vos garanties.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                CallAssistanceButton(title: "Appeler mon conseiller", kind: .secondary, phone: DemoData.advisorPhone)
                Text(verbatim: DemoData.advisorPhone.display)
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
                    .frame(maxWidth: .infinity)
                    .environment(\.layoutDirection, .leftToRight)
            }
            .afaCard()
            .padding(.bottom, AFASpacing.betweenSections)

            SectionHeader(title: "Questions fréquentes").padding(.bottom, 8)
            VStack(spacing: 0) {
                ForEach(Array(DemoData.faq.enumerated()), id: \.offset) { index, item in
                    if index > 0 { AFADivider().padding(.horizontal, 20) }
                    FAQRow(question: item.question, answer: item.answer)
                }
            }
            .afaCard(padding: 0)
        }
    }

    private func numbersCard(_ numbers: [Number]) -> some View {
        VStack(spacing: 0) {
            ForEach(Array(numbers.enumerated()), id: \.element.id) { index, number in
                if index > 0 { AFADivider().padding(.horizontal, 20) }
                PhoneRow(title: number.title, detail: number.detail, phone: number.phone)
            }
        }
        .padding(.vertical, 4)
        .afaCard(padding: 0)
    }
}

struct PhoneRow: View {
    let title: LocalizedStringKey
    let detail: LocalizedStringKey
    let phone: PhoneNumber
    @Environment(\.openURL) private var openURL

    var body: some View {
        Button {
            if let url = phone.telURL { openURL(url) }
        } label: {
            HStack(spacing: 16) {
                ZStack {
                    Circle().fill(AFAColor.surfaceMuted)
                    AFAIconView(icon: .call).foregroundStyle(AFAColor.accent)
                }
                .frame(width: 48, height: 48)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .afaFont(.actionRow)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(detail)
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Text(verbatim: phone.display)
                    .afaFont(.bodyStrong)
                    .foregroundStyle(AFAColor.accent)
                    .environment(\.layoutDirection, .leftToRight)
            }
            .padding(.horizontal, 20)
            .frame(minHeight: 80)
            .contentShape(Rectangle())
        }
        .buttonStyle(RowPressStyle())
        .accessibilityElement(children: .combine)
        .accessibilityHint(Text("Appelle ce numéro"))
    }
}

struct FAQRow: View {
    let question: String
    let answer: String
    @State private var expanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(.easeOut(duration: 0.2)) { expanded.toggle() }
            } label: {
                HStack(spacing: 12) {
                    Text(LocalizedStringKey(question))
                        .afaFont(.actionRow)
                        .foregroundStyle(AFAColor.textPrimary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    AFAIconView(icon: expanded ? .expandLess : .expandMore)
                        .foregroundStyle(AFAColor.textSecondary)
                }
                .padding(.horizontal, 20)
                .frame(minHeight: 64)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityValue(expanded ? Text("Ouvert") : Text("Fermé"))

            if expanded {
                Text(LocalizedStringKey(answer))
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 16)
            }
        }
    }
}

#Preview("Aide") {
    RootView().environment({ let m = AppModel(); m.selectedTab = .help; return m }())
}
