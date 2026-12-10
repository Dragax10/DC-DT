import SwiftUI
import CoreMotion
import UIKit

// MARK: - Inclinaison du téléphone (reflet holographique)

@MainActor
final class TiltMotion: ObservableObject {
    @Published var x: Double = 0   // -1 … 1, gauche / droite
    @Published var y: Double = 0   // -1 … 1, haut / bas

    private let manager = CMMotionManager()

    func start() {
        guard manager.isDeviceMotionAvailable, !manager.isDeviceMotionActive else { return }
        manager.deviceMotionUpdateInterval = 1.0 / 30.0
        manager.startDeviceMotionUpdates(to: .main) { [weak self] motion, _ in
            guard let self, let a = motion?.attitude else { return }
            let clamp: (Double) -> Double = { max(-1, min(1, $0)) }
            withAnimation(.interactiveSpring(response: 0.35, dampingFraction: 0.8)) {
                self.x = clamp(a.roll / 0.6)
                self.y = clamp((a.pitch - 0.7) / 0.6) // téléphone tenu en main, ~40°
            }
        }
    }

    func stop() { manager.stopDeviceMotionUpdates() }
}

// MARK: - Carte contrat bleue holographique

struct ContractCard: View {
    let contract: Contract

    @StateObject private var tilt = TiltMotion()
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var copied = false

    private var tx: Double { reduceMotion ? 0 : tilt.x }
    private var ty: Double { reduceMotion ? 0 : tilt.y }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            header
            Text(contract.product)
                .font(AFAFont.inter(.bold, 30, relativeTo: .largeTitle))
                .tracking(-1.35)
                .foregroundStyle(.white)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
                .padding(.trailing, 64)
            infoPanel
        }
        .padding(.top, 17)
        .padding(.horizontal, 17)
        .padding(.bottom, 16)
        .frame(maxWidth: .infinity, minHeight: 190, alignment: .topLeading)
        .overlay(alignment: .topTrailing) {
            HolographicSeal(tiltX: tx, tiltY: ty)
                .padding(.top, 13)
                .padding(.trailing, 17)
                .accessibilityHidden(true)
        }
        .background { background }
        .clipShape(RoundedRectangle(cornerRadius: 23, style: .continuous))
        .shadow(color: AFAColor.cardShadow.opacity(0.34), radius: 11, y: 8)
        .onAppear { if !reduceMotion { tilt.start() } }
        .onDisappear { tilt.stop() }
        .accessibilityElement(children: .contain)
    }

    // « CONTRAT N° » + numéro + copier
    private var header: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text("Contrat n°")
                .textCase(.uppercase)
                .font(AFAFont.inter(.semibold, 9, relativeTo: .caption2))
                .tracking(1.25)
                .foregroundStyle(AFAColor.cardLabel)
            HStack(spacing: 8) {
                Text(contract.id)
                    .font(AFAFont.inter(.medium, 12, relativeTo: .caption))
                    .tracking(0.36)
                    .foregroundStyle(.white)
                Button {
                    UIPasteboard.general.string = contract.id
                    copied = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) { copied = false }
                } label: {
                    Image(systemName: copied ? "checkmark" : "square.on.square")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 16, height: 16)
                        .contentTransition(.symbolEffect(.replace))
                        .frame(width: 44, height: 44)      // cible tactile
                        .contentShape(Rectangle())
                }
                .padding(-14)
                .sensoryFeedback(.success, trigger: copied) { _, new in new }
                .accessibilityLabel(copied ? "Numéro copié" : "Copier le numéro du contrat")
            }
        }
        .accessibilityElement(children: .contain)
    }

    // Date d'effet · Date de fin · Bénéficiaires
    private var infoPanel: some View {
        HStack(alignment: .top, spacing: 10) {
            field("Date d’effet", contract.startDate)
            field("Date de fin", contract.endDate)
            field("Bénéficiaires", "\(contract.beneficiaries)")
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(AFAColor.cardInfoFill.opacity(0.40))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(AFAColor.cardInfoStroke.opacity(0.26), lineWidth: 1)
        )
    }

    private func field(_ label: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(AFAFont.inter(.regular, 11, relativeTo: .caption2))
                .foregroundStyle(AFAColor.cardLabel)
            Text(value)
                .font(AFAFont.inter(.semibold, 13, relativeTo: .footnote))
                .foregroundStyle(.white)
                .monospacedDigit()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    // Fond : dégradé + guillochis (image Figma) + reflet bleu qui suit l'inclinaison
    private var background: some View {
        Image("CardBackground")
            .resizable()
            .scaledToFill()
            .overlay(alignment: .topLeading) {
                LinearGradient(
                    stops: [
                        .init(color: Color(hex: 0x8DEAFF, opacity: 0), location: 0),
                        .init(color: Color(hex: 0x8DEAFF, opacity: 0), location: 0.26),
                        .init(color: Color(hex: 0x81E0FF, opacity: 0.30), location: 0.49),
                        .init(color: Color(hex: 0x719EFF, opacity: 0.13), location: 0.64),
                        .init(color: Color(hex: 0x6068FF, opacity: 0), location: 0.86),
                        .init(color: Color(hex: 0x6068FF, opacity: 0), location: 1)
                    ],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                )
                .frame(width: 465, height: 286)
                .offset(x: -65 + tx * 70, y: -47 + ty * 40)
                .allowsHitTesting(false)
            }
            .accessibilityHidden(true)
    }
}

// MARK: - Sceau holographique AFA (en haut à droite)

struct HolographicSeal: View {
    var tiltX: Double = 0
    var tiltY: Double = 0

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: 16, style: .continuous)
        shape
            .fill(LinearGradient(
                stops: [
                    .init(color: Color(hex: 0x8F92D5), location: 0),
                    .init(color: Color(hex: 0xE1D6FA), location: 0.23),
                    .init(color: Color(hex: 0x92CFEB), location: 0.52),
                    .init(color: Color(hex: 0xD3F6EC), location: 0.75),
                    .init(color: Color(hex: 0x829EDC), location: 1)
                ],
                startPoint: .topLeading, endPoint: .bottomTrailing))
            .overlay { engraving.clipShape(shape) }
            .overlay(alignment: .topLeading) {
                // Reflet irisé mobile
                LinearGradient(
                    stops: [
                        .init(color: Color(hex: 0xE5BCFF, opacity: 0), location: 0),
                        .init(color: Color(hex: 0xE5BCFF, opacity: 0), location: 0.24),
                        .init(color: Color(hex: 0xF9EBFF, opacity: 0.78), location: 0.44),
                        .init(color: Color(hex: 0xFFFFFF, opacity: 0.80), location: 0.54),
                        .init(color: Color(hex: 0xADFFEC, opacity: 0.55), location: 0.67),
                        .init(color: Color(hex: 0xB4D5FF, opacity: 0), location: 0.87),
                        .init(color: Color(hex: 0xB4D5FF, opacity: 0), location: 1)
                    ],
                    startPoint: .topLeading, endPoint: .bottomTrailing)
                .frame(width: 114, height: 66)
                .offset(x: -27 + tiltX * 30, y: -10 + tiltY * 14)
                .clipShape(shape)
                .allowsHitTesting(false)
            }
            .overlay(alignment: .topLeading) {
                Image("LogoAFA")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 31)
                    .offset(x: 8, y: 12)
            }
            .overlay { shape.strokeBorder(Color(hex: 0xF5FAFF, opacity: 0.70), lineWidth: 1) }
            .frame(width: 64, height: 56)
            .shadow(color: Color(hex: 0x081847, opacity: 0.32), radius: 3, y: 3)
    }

    // Gravure fine en diagonales
    private var engraving: some View {
        Canvas { ctx, size in
            var path = Path()
            var x: CGFloat = -size.height
            while x < size.width {
                path.move(to: CGPoint(x: x, y: size.height))
                path.addLine(to: CGPoint(x: x + size.height, y: 0))
                x += 4
            }
            ctx.stroke(path, with: .color(.white.opacity(0.36)), lineWidth: 0.55)
        }
    }
}

#Preview {
    ContractCard(contract: MockData.contracts[0])
        .padding(20)
        .background(AFAColor.background)
}
