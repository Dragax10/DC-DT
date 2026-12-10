import SwiftUI

// Liste « Mes actions » : lignes de 64, filets inset 20, carte blanche r8

struct ActionItem: Identifiable {
    enum Style { case standard, primary }
    let id = UUID()
    let title: String
    let symbol: String
    var style: Style = .standard
    var action: () -> Void = {}
}

struct ActionList: View {
    let items: [ActionItem]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                Button(action: item.action) {
                    HStack(spacing: 16) {
                        icon(item)
                        Text(item.title)
                            .font(AFAFont.inter(.medium, 17, relativeTo: .body))
                            .foregroundStyle(AFAColor.textPrimary)
                            .multilineTextAlignment(.leading)
                        Spacer(minLength: 0)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    .frame(minHeight: 64)
                    .contentShape(Rectangle())
                }
                .buttonStyle(RowHighlightStyle())

                if index < items.count - 1 {
                    Rectangle()
                        .fill(AFAColor.divider)
                        .frame(height: 1)
                        .padding(.horizontal, 20)
                        .accessibilityHidden(true)
                }
            }
        }
        .padding(.vertical, 4)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous)) // coupe le surlignage, pas l'ombre
        .background(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(AFAColor.surface)
                .shadow(color: AFAColor.shadow.opacity(0.07), radius: 12, y: 8)
        )
    }

    @ViewBuilder
    private func icon(_ item: ActionItem) -> some View {
        switch item.style {
        case .standard:
            Image(systemName: item.symbol)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(AFAColor.textPrimary)
                .frame(width: 32, height: 32)
                .background(Circle().fill(AFAColor.chip))
                .accessibilityHidden(true)
        case .primary:
            // Bouton bleu « verre » (Ajouter un contrat)
            Image(systemName: item.symbol)
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 32, height: 32)
                .background(
                    Circle().fill(LinearGradient(
                        stops: [
                            .init(color: Color(hex: 0x8BDFFF, opacity: 0.86), location: 0),
                            .init(color: Color(hex: 0x329FEA, opacity: 0.97), location: 0.10),
                            .init(color: Color(hex: 0x0275C9), location: 0.23),
                            .init(color: Color(hex: 0x095BC2, opacity: 0.99), location: 0.47),
                            .init(color: Color(hex: 0x174BBA, opacity: 0.98), location: 0.76),
                            .init(color: Color(hex: 0x2264DA, opacity: 0.94), location: 1)
                        ],
                        startPoint: .top, endPoint: .bottom))
                )
                .overlay(
                    Circle().strokeBorder(LinearGradient(
                        stops: [
                            .init(color: Color(hex: 0xE5FAFF, opacity: 0.96), location: 0),
                            .init(color: Color(hex: 0x9BE0FF, opacity: 0.60), location: 0.29),
                            .init(color: Color(hex: 0x64B5FF, opacity: 0.24), location: 0.65),
                            .init(color: Color(hex: 0xA5DDFF, opacity: 0.76), location: 1)
                        ],
                        startPoint: .top, endPoint: .bottom), lineWidth: 1)
                )
                .shadow(color: Color(hex: 0x086BD0, opacity: 0.37), radius: 5, y: 3)
                .accessibilityHidden(true)
        }
    }
}

struct RowHighlightStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? AFAColor.chip : Color.clear)
    }
}

#Preview {
    ActionList(items: [
        .init(title: "Déclarer un dossier", symbol: "square.and.pencil"),
        .init(title: "Historique des sinistres", symbol: "clock.arrow.circlepath"),
        .init(title: "Ajouter un contrat", symbol: "plus", style: .primary)
    ])
    .padding(20)
    .background(AFAColor.background)
}
