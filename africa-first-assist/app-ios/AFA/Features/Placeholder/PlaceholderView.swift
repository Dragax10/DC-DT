import SwiftUI

// Onglets pas encore construits.
struct PlaceholderView: View {
    let title: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "hammer")
                .font(.system(size: 32))
                .foregroundStyle(AFAColor.textSecondary)
            Text(title)
                .font(AFAFont.inter(.semibold, 22, relativeTo: .title2))
                .foregroundStyle(AFAColor.textPrimary)
            Text("Écran à venir.")
                .font(AFAFont.inter(.regular, 16, relativeTo: .body))
                .foregroundStyle(AFAColor.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AFAColor.background)
    }
}
