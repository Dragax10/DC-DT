import SwiftUI

// Carte « Nouveautés » 293 × 316, zone image 136

struct NewsCard: View {
    let item: NewsItem

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Rectangle()
                .fill(AFAColor.newsImage)
                .frame(height: 136)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 6) {
                Text(item.title)
                    .font(AFAFont.inter(.semibold, 22, relativeTo: .title2))
                    .tracking(-0.33)
                    .foregroundStyle(AFAColor.textPrimary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                Text(item.summary)
                    .font(AFAFont.inter(.regular, 16, relativeTo: .body))
                    .foregroundStyle(AFAColor.textSecondary)
                    .lineLimit(2)
                Text(item.date)
                    .font(AFAFont.inter(.regular, 14, relativeTo: .footnote))
                    .foregroundStyle(AFAColor.textSecondary)
            }
            .padding(.top, 18)
            .padding(.horizontal, 20)
            .padding(.bottom, 22)
            Spacer(minLength: 0)
        }
        .frame(width: 293, height: 316, alignment: .top)
        .background(AFAColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: AFAColor.shadow.opacity(0.07), radius: 12, y: 8)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }
}

#Preview {
    NewsCard(item: MockData.news[0]).padding().background(AFAColor.background)
}
