import SwiftUI

/// Toaster façon Lemonade : carte blanche en haut de l'écran, cercle d'icône de 48 pt,
/// message sur deux lignes (mots clés en gras via Markdown), croix de fermeture (cible 48).
/// Info : cercle gris, « i » bleu. Urgent : cercle marine, « ! » blanc. Jamais de rouge.
struct AFAToast: View {
    let kind: ToastMessage.Kind
    let message: LocalizedStringKey
    var onClose: (() -> Void)?
    var onTap: (() -> Void)?

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle().fill(kind == .urgent ? AFAColor.navy : AFAColor.surfaceMuted)
                AFAIconView(icon: kind == .urgent ? .priorityHigh : .info, size: 24, scalesWithText: false)
                    .foregroundStyle(kind == .urgent ? Color.white : AFAColor.accent)
            }
            .frame(width: 48, height: 48)

            Text(message)
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
                .onTapGesture { onTap?() }
                .accessibilityAddTraits(onTap == nil ? [] : .isButton)

            if let onClose {
                Button(action: onClose) {
                    AFAIconView(icon: .close, size: 22)
                        .foregroundStyle(AFAColor.textSecondary)
                        .frame(width: 48, height: 48)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("Fermer"))
            }
        }
        .padding(.leading, 14)
        .padding(.trailing, onClose == nil ? 14 : 4)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AFAColor.surface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .afaCardShadow()
        .accessibilityElement(children: .contain)
    }
}

#Preview("Toaster · variantes") {
    VStack(spacing: 16) {
        AFAToast(kind: .info, message: "Dépannage : **arrivée estimée vers 23:15.**", onClose: {})
        AFAToast(kind: .urgent, message: "Votre contrat Voyage **expire dans 22 jours.**", onClose: {})
        AFAToast(kind: .info, message: "**Numéro copié.**")
    }
    .padding(20)
    .background(AFAColor.background)
}
