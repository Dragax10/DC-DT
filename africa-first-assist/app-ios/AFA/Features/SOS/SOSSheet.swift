import SwiftUI

// Feuille SOS : Appeler · Être rappelé · Écrire.
// Règle AFA : l'app n'envoie aucune donnée au plateau. « Appeler » ouvre simplement l'appel téléphonique.

struct SOSSheet: View {
    var contractNumber: String?
    @Environment(\.openURL) private var openURL
    @Environment(\.dismiss) private var dismiss
    @State private var copied = false

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Besoin d’aide ?")
                    .font(AFAFont.inter(.bold, 28, relativeTo: .title))
                    .foregroundStyle(AFAColor.textPrimary)
                    .accessibilityAddTraits(.isHeader)
                Text("Choisissez comment être aidé.")
                    .font(AFAFont.inter(.regular, 16, relativeTo: .body))
                    .foregroundStyle(AFAColor.textSecondary)
            }

            Button {
                if let url = URL(string: "tel:\(AFAConfig.assistancePhone)") { openURL(url) }
            } label: {
                Label("Appeler l’assistance", systemImage: "phone.fill")
                    .font(AFAFont.inter(.semibold, 17, relativeTo: .body))
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .foregroundStyle(.white)
                    .background(Capsule().fill(AFAColor.sos))
            }
            .buttonStyle(PressScaleStyle())

            HStack(spacing: 12) {
                secondary("Être rappelé", "phone.arrow.down.left")
                secondary("Écrire", "bubble.left.and.text.bubble.right")
            }

            if let contractNumber {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Votre contrat")
                            .font(AFAFont.inter(.regular, 14, relativeTo: .footnote))
                            .foregroundStyle(AFAColor.textSecondary)
                        Text(contractNumber)
                            .font(AFAFont.inter(.semibold, 16, relativeTo: .body))
                            .foregroundStyle(AFAColor.textPrimary)
                    }
                    Spacer()
                    Button(copied ? "Copié" : "Copier") {
                        UIPasteboard.general.string = contractNumber
                        copied = true
                    }
                    .font(AFAFont.inter(.semibold, 16, relativeTo: .body))
                    .foregroundStyle(AFAColor.brand)
                    .frame(minWidth: 48, minHeight: 48)
                    .sensoryFeedback(.success, trigger: copied) { _, new in new }
                }
                .padding(16)
                .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(AFAColor.background))
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 24)
        .padding(.top, 28)
    }

    private func secondary(_ title: String, _ symbol: String) -> some View {
        Button {
            // Parcours à construire (UF1 : S03 Être rappelé, S04 Chat).
        } label: {
            Label(title, systemImage: symbol)
                .font(AFAFont.inter(.semibold, 16, relativeTo: .body))
                .foregroundStyle(AFAColor.textPrimary)
                .frame(maxWidth: .infinity, minHeight: 52)
                .background(Capsule().strokeBorder(AFAColor.divider, lineWidth: 1.5))
        }
        .buttonStyle(PressScaleStyle())
    }
}

#Preview {
    Text("").sheet(isPresented: .constant(true)) {
        SOSSheet(contractNumber: "AUTO-2026-0481").presentationDetents([.medium])
    }
}
