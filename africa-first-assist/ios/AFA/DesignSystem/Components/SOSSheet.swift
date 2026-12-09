import SwiftUI

/// Feuille SOS : « Besoin d'aide ? » et trois choix, Appeler · Être rappelé · Chat.
/// Le SOS est un appel : l'app n'envoie aucune donnée au plateau (règle 3).
/// Hors ligne, seul « Appeler » est actif, avec une explication.
struct SOSSheet: View {
    let contractNumber: String?
    let isOffline: Bool
    let assistancePhone: PhoneNumber
    var onCall: () -> Void
    var onCallback: () -> Void
    var onChat: () -> Void
    var onCopyNumber: (String) -> Void
    var onClose: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Besoin d'aide ?")
                            .afaFont(.screenTitle)
                            .foregroundStyle(AFAColor.textPrimary)
                            .accessibilityAddTraits(.isHeader)
                        Text("L'assistance répond 24 h/24, 7 j/7.")
                            .afaFont(.body)
                            .foregroundStyle(AFAColor.textSecondary)
                    }
                    Spacer()
                    Button(action: onClose) {
                        AFAIconView(icon: .close)
                            .foregroundStyle(AFAColor.textPrimary)
                            .frame(width: 48, height: 48)
                            .background(AFAColor.surfaceMuted, in: Circle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Text("Fermer"))
                }

                // 1. Appeler : toujours actif, même hors ligne.
                VStack(alignment: .leading, spacing: 8) {
                    Button(action: onCall) {
                        AFAButtonLabel("Appeler l'assistance", icon: .call)
                    }
                    .buttonStyle(.afaSOS)
                    .accessibilityHint(Text("Lance un appel téléphonique au \(assistancePhone.display)"))
                    Text("\(AFAFormat.isolated(assistancePhone.display)) · marche sans internet")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)
                }

                if isOffline {
                    HStack(alignment: .top, spacing: 10) {
                        AFAIconView(icon: .wifiOff, size: 20)
                        Text("Vous êtes hors ligne. L'appel marche sans internet. Le rappel et le chat reviendront avec le réseau.")
                            .afaFont(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .foregroundStyle(AFAColor.textPrimary)
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(AFAColor.surfaceMuted, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .accessibilityElement(children: .combine)
                }

                VStack(spacing: 12) {
                    Button(action: onCallback) {
                        AFAButtonLabel("Être rappelé", icon: .phoneCallback)
                    }
                    .buttonStyle(.afaSecondary)
                    Button(action: onChat) {
                        AFAButtonLabel("Écrire dans le chat", icon: .chat)
                    }
                    .buttonStyle(.afaSecondary)
                }
                .disabled(isOffline)

                if let contractNumber {
                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Votre n° de contrat")
                                .afaFont(.secondary)
                                .foregroundStyle(AFAColor.textSecondary)
                            Text(verbatim: contractNumber)
                                .afaFont(.bodyStrong)
                                .foregroundStyle(AFAColor.textPrimary)
                                .environment(\.layoutDirection, .leftToRight)
                        }
                        .accessibilityElement(children: .combine)
                        Spacer()
                        Button {
                            onCopyNumber(contractNumber)
                        } label: {
                            AFAButtonLabel("Copier", icon: .contentCopy)
                        }
                        .buttonStyle(.afaSecondaryCompact)
                        .accessibilityLabel(Text("Copier le numéro de contrat"))
                    }
                    .padding(16)
                    .background(AFAColor.surfaceMuted, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                }

                Text("En danger immédiat ? Appelez le 15 (ambulance) ou le 19 (police).")
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(AFASpacing.screen)
            .padding(.top, 8)
        }
        .background(AFAColor.surface)
    }
}

/// SOS compact, en haut du chat de déclaration : même rouge, même rôle.
struct CompactSOSButton: View {
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(verbatim: "SOS")
                .font(.custom(AFAFontName.bold, fixedSize: 15))
                .foregroundStyle(.white)
                .padding(.horizontal, 14)
                .frame(minWidth: 48, minHeight: 36)
                .background(AFAColor.sos, in: Capsule())
                .overlay(Capsule().strokeBorder(AFAColor.sosRing, lineWidth: 2))
                .frame(minHeight: 48)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text("SOS, appeler l'assistance"))
        .environment(\.layoutDirection, .leftToRight)
    }
}

#Preview("Feuille SOS · en ligne") {
    SOSSheet(contractNumber: "AUTO-2026-0481", isOffline: false, assistancePhone: DemoData.assistancePhone,
             onCall: {}, onCallback: {}, onChat: {}, onCopyNumber: { _ in }, onClose: {})
}

#Preview("Feuille SOS · hors ligne") {
    SOSSheet(contractNumber: "AUTO-2026-0481", isOffline: true, assistancePhone: DemoData.assistancePhone,
             onCall: {}, onCallback: {}, onChat: {}, onCopyNumber: { _ in }, onClose: {})
}

#Preview("Feuille SOS · arabe, sombre") {
    SOSSheet(contractNumber: nil, isOffline: false, assistancePhone: DemoData.assistancePhone,
             onCall: {}, onCallback: {}, onChat: {}, onCopyNumber: { _ in }, onClose: {})
        .environment(\.layoutDirection, .rightToLeft)
        .environment(\.locale, Locale(identifier: "ar_MA"))
        .preferredColorScheme(.dark)
}

#Preview("SOS compact") {
    CompactSOSButton {}
        .padding()
}
