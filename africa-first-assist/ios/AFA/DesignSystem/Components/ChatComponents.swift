import SwiftUI

/// Bulle de chat de la déclaration. L'assistant parle à gauche, la personne répond à droite
/// (inversé automatiquement en arabe).
struct ChatBubble: View {
    enum Role { case assistant, user }
    let role: Role
    let text: Text
    var onEdit: (() -> Void)?

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            if role == .user { Spacer(minLength: 48) }
            VStack(alignment: role == .user ? .trailing : .leading, spacing: 4) {
                text
                    .afaFont(.body)
                    .foregroundStyle(role == .user ? Color.white : AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(role == .user ? AFAColor.brand : AFAColor.surface,
                                in: BubbleShape(role: role))
                    .shadow(color: .black.opacity(role == .assistant ? 0.04 : 0), radius: 6, x: 0, y: 2)
                if let onEdit {
                    Button("Modifier", action: onEdit)
                        .buttonStyle(.afaLinkOnBackground)
                        .accessibilityHint(Text("Modifier cette réponse"))
                }
            }
            if role == .assistant { Spacer(minLength: 48) }
        }
        .frame(maxWidth: .infinity, alignment: role == .user ? .trailing : .leading)
        .accessibilityElement(children: .combine)
    }
}

/// Forme de bulle : coins arrondis, coin « queue » plus petit côté locuteur.
struct BubbleShape: Shape {
    let role: ChatBubble.Role

    func path(in rect: CGRect) -> Path {
        let big: CGFloat = 20
        let small: CGFloat = 6
        let radii = role == .user
            ? RectangleCornerRadii(topLeading: big, bottomLeading: big, bottomTrailing: small, topTrailing: big)
            : RectangleCornerRadii(topLeading: big, bottomLeading: small, bottomTrailing: big, topTrailing: big)
        return UnevenRoundedRectangle(cornerRadii: radii, style: .continuous).path(in: rect)
    }
}

/// Réponse rapide proposée à la personne.
struct QuickReply: Identifiable {
    let id: String
    let title: LocalizedStringKey
    var icon: AFAIcon?
    var illustration: String?
    /// Marquée d'une étincelle (règle 5).
    var isSuggestion = false
    var isProminent = false
}

/// Réponses rapides : des pilules empilées, alignées côté personne. Cibles ≥ 48.
struct QuickReplies: View {
    let replies: [QuickReply]
    var onSelect: (QuickReply) -> Void

    var body: some View {
        VStack(alignment: .trailing, spacing: 10) {
            ForEach(replies) { reply in
                Button {
                    onSelect(reply)
                } label: {
                    HStack(spacing: 8) {
                        if let illustration = reply.illustration {
                            Image(illustration)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 36, height: 36)
                                .accessibilityHidden(true)
                        } else if let icon = reply.icon {
                            AFAIconView(icon: icon, size: 20)
                        }
                        Text(reply.title)
                            .afaFont(.bodyStrong)
                            .multilineTextAlignment(.leading)
                        if reply.isSuggestion { SparkleMark() }
                    }
                    .foregroundStyle(reply.isProminent ? Color.white : AFAColor.accent)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .frame(minHeight: 48)
                    .background(reply.isProminent ? AFAColor.brand : AFAColor.surface, in: Capsule())
                    .overlay(Capsule().strokeBorder(reply.isProminent ? Color.clear : AFAColor.accent.opacity(0.5), lineWidth: 1.5))
                    .contentShape(Capsule())
                }
                .buttonStyle(CardPressStyle())
                .accessibilityValue(reply.isSuggestion ? Text("Suggestion") : Text(verbatim: ""))
            }
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

/// « Étape n sur 7 ».
struct StepLabel: View {
    let step: Int
    let total: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Étape \(step) sur \(total)")
                .afaFont(.status)
                .foregroundStyle(AFAColor.textSecondary)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(AFAColor.divider)
                    Capsule().fill(AFAColor.accent)
                        .frame(width: geo.size.width * CGFloat(step) / CGFloat(max(total, 1)))
                }
            }
            .frame(height: 4)
            .accessibilityHidden(true)
        }
    }
}

/// Indicateur « l'assistant écrit… », figé si « Réduire les animations ».
struct TypingIndicator: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var phase = 0.0

    var body: some View {
        HStack(spacing: 5) {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(AFAColor.textSecondary)
                    .frame(width: 7, height: 7)
                    .opacity(reduceMotion ? 0.6 : 0.3 + 0.7 * abs(sin(phase + Double(i) * 0.6)))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(AFAColor.surface, in: BubbleShape(role: .assistant))
        .frame(maxWidth: .infinity, alignment: .leading)
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.linear(duration: 1.2).repeatForever(autoreverses: false)) { phase = .pi }
        }
        .accessibilityLabel(Text("L'assistant écrit"))
    }
}

#Preview("Chat") {
    ScrollView {
        VStack(spacing: 16) {
            StepLabel(step: 4, total: 7)
            ChatBubble(role: .assistant, text: Text("Que s'est-il passé ?"))
            ChatBubble(role: .user, text: Text("Hospitalisation"), onEdit: {})
            TypingIndicator()
            QuickReplies(replies: [
                QuickReply(id: "a", title: "Au Maroc", icon: .myLocation, isSuggestion: true),
                QuickReply(id: "b", title: "À l'étranger", icon: .public),
                QuickReply(id: "c", title: "Hospitalisation", illustration: "Icone3D-hospitalisation"),
                QuickReply(id: "d", title: "Commencer", isProminent: true),
            ]) { _ in }
        }
        .padding(20)
    }
    .background(AFAColor.background)
}
