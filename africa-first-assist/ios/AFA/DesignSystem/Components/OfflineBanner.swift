import SwiftUI

/// Bandeau hors ligne : « Hors ligne · mis à jour à 14:32 ». Marine, jamais rouge.
struct OfflineBanner: View {
    let updatedAt: Date

    var body: some View {
        HStack(spacing: 10) {
            AFAIconView(icon: .wifiOff, size: 20)
            Text("Hors ligne · mis à jour à \(AFAFormat.time(updatedAt))")
                .afaFont(.status)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(AFAColor.navy, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isStaticText)
    }
}

#Preview("Bandeau hors ligne") {
    OfflineBanner(updatedAt: DemoClock.date(2026, 12, 9, 14, 32))
        .padding(20)
        .background(AFAColor.background)
}
