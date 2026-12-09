import SwiftUI

/// Carte holographique : seulement en tête du détail d'un contrat (Figma 313:1196).
/// Aucune illustration ni icône 3D. Ordre de lecture : produit et logo, « Valable jusqu'au » + date en grand,
/// « Depuis le » et « Bénéficiaires », n° de contrat + « Copier ».
/// Fond : dégradé #06182C → #0B2A45 → #1F4E80 → #0275C9, reflets irisés gardés dans le tiers
/// du côté opposé au texte, grain fin, léger reflet qui suit l'inclinaison (coupé si « Réduire les animations »).
/// Texte blanc : ≥ 4,8:1 en tout point (pire cas : blanc sur #0275C9).
struct HoloContractCard: View {
    let contract: Contract
    var onCopy: () -> Void

    @Environment(\.locale) private var locale
    @Environment(\.layoutDirection) private var layoutDirection
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var tilt = MotionTilt()

    static let gradient = LinearGradient(
        stops: [
            .init(color: Color(red: 0x06 / 255, green: 0x18 / 255, blue: 0x2C / 255), location: 0),
            .init(color: Color(red: 0x0B / 255, green: 0x2A / 255, blue: 0x45 / 255), location: 0.38),
            .init(color: Color(red: 0x1F / 255, green: 0x4E / 255, blue: 0x80 / 255), location: 0.75),
            .init(color: Color(red: 0x02 / 255, green: 0x75 / 255, blue: 0xC9 / 255), location: 1),
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top) {
                Text(LocalizedStringKey(contract.product))
                    .afaFont(.cardTitle)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 12)
                AFALogoPlaceholder()
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(contract.isExpired ? LocalizedStringKey("A pris fin le") : LocalizedStringKey("Valable jusqu'au"))
                    .afaFont(.body)
                Text(verbatim: AFAFormat.longDate(contract.validUntil, locale: locale))
                    .afaFont(.display)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.top, 28)

            datesRow
                .padding(.top, 16)

            Rectangle()
                .fill(Color.white.opacity(0.22))
                .frame(height: 1)
                .padding(.vertical, 16)

            numberRow
        }
        .foregroundStyle(.white)
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background { background }
        .clipShape(RoundedRectangle(cornerRadius: AFARadius.largeCard, style: .continuous))
        .shadow(color: Color(red: 0.02, green: 0.1, blue: 0.2).opacity(0.25), radius: 18, x: 0, y: 12)
        .onAppear { if !reduceMotion { tilt.start() } }
        .onDisappear { tilt.stop() }
        .onChange(of: reduceMotion) { _, reduce in
            if reduce { tilt.stop() } else { tilt.start() }
        }
    }

    @ViewBuilder private var datesRow: some View {
        let since = VStack(alignment: .leading, spacing: 2) {
            Text("Depuis le").afaFont(.secondary)
            Text(verbatim: AFAFormat.shortDate(contract.since, locale: locale)).afaFont(.bodyStrong)
        }
        .accessibilityElement(children: .combine)
        let count = VStack(alignment: .leading, spacing: 2) {
            Text("Bénéficiaires").afaFont(.secondary)
            Text(verbatim: "\(contract.beneficiaries.count)").afaFont(.bodyStrong)
        }
        .accessibilityElement(children: .combine)

        if typeSize.isAccessibilitySize {
            VStack(alignment: .leading, spacing: 12) { since; count }
        } else {
            HStack(alignment: .top, spacing: 32) { since; count }
        }
    }

    @ViewBuilder private var numberRow: some View {
        let number = VStack(alignment: .leading, spacing: 2) {
            Text("N° de contrat").afaFont(.secondary)
            Text(verbatim: contract.number)
                .font(.custom(AFAFontName.semiBold, size: 17, relativeTo: .headline))
                .tracking(1)
                .environment(\.layoutDirection, .leftToRight)
        }
        .accessibilityElement(children: .combine)

        let copy = Button(action: onCopy) {
            HStack(spacing: 6) {
                AFAIconView(icon: .contentCopy, size: 20)
                Text("Copier").afaFont(.bodyStrong)
            }
            .padding(.horizontal, 16)
            .frame(minHeight: 48)
            .background(Color.white.opacity(0.14), in: Capsule())
            .overlay(Capsule().strokeBorder(Color.white.opacity(0.45), lineWidth: 1))
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text("Copier le numéro de contrat"))

        if typeSize.isAccessibilitySize {
            VStack(alignment: .leading, spacing: 12) { number; copy }
        } else {
            HStack(alignment: .center) { number; Spacer(minLength: 12); copy }
        }
    }

    // MARK: Fond

    private var background: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {
                Self.gradient

                // Reflets irisés : gardés dans le dernier tiers (hors de la colonne de texte).
                ZStack {
                    ForEach(0..<4, id: \.self) { i in
                        let colors: [Color] = [
                            Color(red: 0.55, green: 0.95, blue: 1.0),
                            Color(red: 0.75, green: 0.6, blue: 1.0),
                            Color(red: 0.5, green: 1.0, blue: 0.8),
                            Color(red: 1.0, green: 0.75, blue: 0.9),
                        ]
                        Rectangle()
                            .fill(LinearGradient(colors: [.clear, colors[i].opacity(0.55), .clear],
                                                 startPoint: .leading, endPoint: .trailing))
                            .frame(width: w * 0.09, height: h * 2)
                            .rotationEffect(.degrees(24))
                            .offset(x: w * (0.2 + Double(i) * 0.075) + tilt.x * 18,
                                    y: tilt.y * 10)
                            .blendMode(.screen)
                    }
                }
                .frame(width: w, height: h)
                .mask(
                    LinearGradient(stops: [
                        .init(color: .clear, location: 0),
                        .init(color: .clear, location: 0.64),
                        .init(color: .black, location: 0.78),
                        .init(color: .black, location: 1),
                    ], startPoint: .leading, endPoint: .trailing)
                )

                // Léger reflet qui suit l'inclinaison.
                RadialGradient(colors: [Color.white.opacity(0.16), .clear],
                               center: UnitPoint(x: 0.78 + tilt.x * 0.15, y: 0.2 + tilt.y * 0.15),
                               startRadius: 0, endRadius: max(w, h) * 0.55)
                    .blendMode(.softLight)

                // Grain fin.
                HoloGrain()
                    .opacity(0.09)
                    .blendMode(.overlay)
            }
            // En arabe, le texte est à droite : les reflets passent à gauche.
            .scaleEffect(x: layoutDirection == .rightToLeft ? -1 : 1, y: 1)
        }
        .accessibilityHidden(true)
    }
}

/// Grain fin, déterministe (mêmes points à chaque rendu).
struct HoloGrain: View {
    var body: some View {
        Canvas { context, size in
            var seed: UInt64 = 0x9E3779B97F4A7C15
            func next() -> Double {
                seed = seed &* 6364136223846793005 &+ 1442695040888963407
                return Double(seed >> 33) / Double(UInt32.max >> 1)
            }
            let count = Int(size.width * size.height / 18)
            for _ in 0..<count {
                let rect = CGRect(x: next() * size.width, y: next() * size.height, width: 1, height: 1)
                context.fill(Path(rect), with: .color(next() > 0.5 ? .white : .black))
            }
        }
        .allowsHitTesting(false)
    }
}

/// Emplacement réservé au logo AFA : le fichier logo-afa.svg n'a pas été fourni.
/// On ne dessine pas de logo (consigne du prompt).
struct AFALogoPlaceholder: View {
    var body: some View {
        Text("Logo AFA")
            .font(.custom(AFAFontName.medium, fixedSize: 14))
            .foregroundStyle(.white.opacity(0.85))
            .padding(.horizontal, 8)
            .frame(height: 32)
            .overlay(RoundedRectangle(cornerRadius: 6).strokeBorder(style: StrokeStyle(lineWidth: 1, dash: [3, 3])).foregroundStyle(.white.opacity(0.6)))
            .environment(\.layoutDirection, .leftToRight)
            .accessibilityLabel(Text("Africa First Assist"))
    }
}

#Preview("Carte holographique") {
    ScrollView {
        VStack(spacing: 24) {
            HoloContractCard(contract: DemoData.auto, onCopy: {})
            HoloContractCard(contract: DemoData.expiredTravel, onCopy: {})
        }
        .padding(20)
    }
    .background(AFAColor.background)
}

#Preview("Carte holographique · arabe, AX3") {
    ScrollView {
        HoloContractCard(contract: DemoData.travel, onCopy: {})
            .padding(20)
    }
    .environment(\.layoutDirection, .rightToLeft)
    .environment(\.locale, Locale(identifier: "ar_MA"))
    .dynamicTypeSize(.accessibility3)
}
