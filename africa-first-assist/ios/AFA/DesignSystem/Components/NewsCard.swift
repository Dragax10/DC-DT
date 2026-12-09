import SwiftUI

/// Carte d'actualité AFA. Contenu inventé marqué « [Exemple] ». Zone image réservée (à venir).
struct NewsCard: View {
    let item: NewsItem
    var action: () -> Void = {}

    @Environment(\.locale) private var locale

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 0) {
                ZStack {
                    LinearGradient(colors: [AFAColor.surfaceMuted, AFAColor.divider],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                    AFAIconView(icon: .image, size: 32)
                        .foregroundStyle(AFAColor.textSecondary)
                }
                .frame(height: 136)
                .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 8) {
                    HStack(alignment: .top, spacing: 8) {
                        Text(LocalizedStringKey(item.title))
                            .afaFont(.sectionTitle)
                            .foregroundStyle(AFAColor.textPrimary)
                            .fixedSize(horizontal: false, vertical: true)
                        Spacer(minLength: 0)
                        if !item.isRead {
                            Circle().fill(AFAColor.accent).frame(width: 10, height: 10)
                                .padding(.top, 8)
                                .accessibilityHidden(true)
                        }
                    }
                    Text(LocalizedStringKey(item.summary))
                        .afaFont(.body)
                        .foregroundStyle(AFAColor.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(verbatim: AFAFormat.longDate(item.date, locale: locale))
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                }
                .padding(20)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AFAColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: AFARadius.card, style: .continuous))
            .afaCardShadow()
        }
        .buttonStyle(CardPressStyle())
        .accessibilityElement(children: .combine)
        .accessibilityValue(item.isRead ? Text(verbatim: "") : Text("Non lu"))
    }
}

#Preview("Carte nouveauté") {
    ScrollView {
        VStack(spacing: 16) {
            ForEach(DemoData.news) { NewsCard(item: $0) }
        }
        .padding(20)
    }
    .background(AFAColor.background)
}
