import SwiftUI

/// Page « Partagez votre position » (L02), ouverte par le lien du SMS envoyé par le plateau.
/// États : demande, position envoyée (E09), position refusée et envoi d'un repère (E03), lien expiré (E04).
/// La fenêtre d'autorisation est simulée pour la démo (l'issue dépend du scénario et du choix du testeur).
struct LocationShareView: View {
    var onClose: () -> Void
    @Environment(AppModel.self) private var model
    @State private var state: ShareState = .intro
    @State private var showsPermission = false
    @State private var landmark = ""
    @FocusState private var landmarkFocused: Bool

    enum ShareState: Equatable {
        case intro, sharing, shared, denied, sendingLandmark, landmarkSent, expired
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                switch state {
                case .intro, .sharing: intro
                case .shared: shared
                case .denied, .sendingLandmark: denied
                case .landmarkSent: landmarkSent
                case .expired: expired
                }
            }
            .padding(AFASpacing.screen)
        }
        .afaPushedScreen("Partagez votre position")
        .onAppear { if model.config.trackingLinkExpired { state = .expired } }
        .alert(Text("Autoriser « AFA » à utiliser votre position ?"), isPresented: $showsPermission) {
            Button("Autoriser une fois") { Task { await share(allowed: true) } }
            Button("Autoriser lorsque l'app est active") { Task { await share(allowed: true) } }
            Button("Ne pas autoriser", role: .cancel) { Task { await share(allowed: false) } }
        } message: {
            Text("Votre position est envoyée à l'agent pour cette demande seulement.")
        }
    }

    private var intro: some View {
        VStack(alignment: .leading, spacing: 20) {
            icon(.shareLocation)
            Text("Aidez l'agent à vous trouver")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("Votre position sert à envoyer l'aide au bon endroit. Elle est partagée pour cette demande seulement.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Button {
                showsPermission = true
            } label: {
                if state == .sharing {
                    HStack(spacing: 10) { ProgressView().tint(.white); Text("Envoi en cours…") }
                } else {
                    AFAButtonLabel("Partager ma position", icon: .myLocation)
                }
            }
            .buttonStyle(.afaPrimary)
            .disabled(state == .sharing)
            Button("Indiquer un repère à la place") { state = .denied }
                .buttonStyle(.afaLink)
        }
    }

    private var shared: some View {
        VStack(alignment: .leading, spacing: 20) {
            icon(.checkCircle, color: AFAColor.statusActive)
            Text("Position envoyée")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("L'agent sait où vous êtes. Restez en sécurité, l'aide est organisée.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            followButton
        }
    }

    private var denied: some View {
        VStack(alignment: .leading, spacing: 20) {
            icon(.pinDrop)
            Text("Indiquez un repère")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("Votre position n'est pas partagée. Donnez une ville, une route ou une borne kilométrique : l'agent s'en sert pour vous trouver.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            TextField(text: $landmark, axis: .vertical) {
                Text("Ex. : A3, sens Rabat, km 42")
            }
            .focused($landmarkFocused)
            .lineLimit(2...4)
            .afaFont(.body)
            .padding(16)
            .frame(minHeight: 56)
            .background(AFAColor.surface, in: RoundedRectangle(cornerRadius: AFARadius.field, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: AFARadius.field).strokeBorder(landmarkFocused ? AFAColor.accent : AFAColor.divider, lineWidth: landmarkFocused ? 2 : 1))

            Button {
                Task { await sendLandmark() }
            } label: {
                if state == .sendingLandmark {
                    HStack(spacing: 10) { ProgressView().tint(.white); Text("Envoi en cours…") }
                } else {
                    Text("Envoyer le repère")
                }
            }
            .buttonStyle(.afaPrimary)
            .disabled(landmark.trimmingCharacters(in: .whitespaces).count < 3 || state == .sendingLandmark)

            Text("Vous pouvez aussi le dire à l'agent par téléphone.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
            CallAssistanceButton(kind: .secondary)
        }
    }

    private var landmarkSent: some View {
        VStack(alignment: .leading, spacing: 20) {
            icon(.checkCircle, color: AFAColor.statusActive)
            Text("Repère envoyé")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("L'agent a reçu : « \(landmark) ». Il peut vous rappeler pour préciser.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            followButton
        }
    }

    private var expired: some View {
        VStack(alignment: .leading, spacing: 20) {
            icon(.linkOff)
            Text("Ce lien a expiré")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("La demande est terminée ou le lien n'est plus valable. Si vous avez encore besoin d'aide, appelez l'assistance.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            CallAssistanceButton(kind: .sos)
            Button("Ouvrir l'application", action: onClose)
                .buttonStyle(.afaSecondary)
        }
    }

    private var followButton: some View {
        Button {
            model.selectedTab = .home
            onClose()
        } label: {
            Text("Suivre ma demande")
        }
        .buttonStyle(.afaPrimary)
    }

    private func icon(_ icon: AFAIcon, color: Color = AFAColor.accent) -> some View {
        ZStack {
            Circle().fill(AFAColor.surfaceMuted)
            AFAIconView(icon: icon, size: 32).foregroundStyle(color)
        }
        .frame(width: 72, height: 72)
        .padding(.top, 12)
    }

    private func share(allowed: Bool) async {
        guard allowed else { state = .denied; return }
        state = .sharing
        let outcome = (try? await model.services.assistance.sharePosition()) ?? .denied
        state = outcome == .shared ? .shared : .denied
    }

    private func sendLandmark() async {
        landmarkFocused = false
        state = .sendingLandmark
        do {
            try await model.services.assistance.sendLandmark(landmark)
            state = .landmarkSent
        } catch {
            state = .denied
            model.showToast(.info, "Le repère n'est pas parti. **Dites-le à l'agent par téléphone.**")
        }
    }
}

#Preview("Partagez votre position") {
    NavigationStack { LocationShareView(onClose: {}) }
        .environment(AppModel())
}

#Preview("Lien expiré") {
    NavigationStack { LocationShareView(onClose: {}) }
        .environment(AppModel(scenario: .errors))
}
