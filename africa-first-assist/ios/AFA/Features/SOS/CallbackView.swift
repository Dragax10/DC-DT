import SwiftUI

/// Être rappelé (S03) : numéro prérempli et modifiable ; envoi réussi avec délai estimé (S03b)
/// ou échec, numéro gardé et « Appeler » en premier (S03c).
struct CallbackView: View {
    var onClose: () -> Void
    @Environment(AppModel.self) private var model
    @State private var phone = ""
    @State private var state: SendState = .editing
    @FocusState private var focused: Bool

    enum SendState: Equatable {
        case editing, sending, sent(CallbackConfirmation), failed
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                switch state {
                case .editing, .sending:
                    form
                case .sent(let confirmation):
                    success(confirmation)
                case .failed:
                    failure
                }
            }
            .padding(AFASpacing.screen)
        }
        .afaPushedScreen("Être rappelé")
        .onAppear { if phone.isEmpty { phone = model.user.phone.display } }
    }

    private var form: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Un agent de l'assistance vous rappelle sur ce numéro.")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)

            VStack(alignment: .leading, spacing: 8) {
                Text("Votre numéro")
                    .afaFont(.status)
                    .foregroundStyle(AFAColor.textSecondary)
                TextField(text: $phone) { Text("Votre numéro") }
                    .keyboardType(.phonePad)
                    .textContentType(.telephoneNumber)
                    .focused($focused)
                    .afaFont(.actionRow)
                    .foregroundStyle(AFAColor.textPrimary)
                    .padding(.horizontal, 16)
                    .frame(minHeight: 56)
                    .background(AFAColor.surface, in: RoundedRectangle(cornerRadius: AFARadius.field, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: AFARadius.field).strokeBorder(focused ? AFAColor.accent : AFAColor.divider, lineWidth: focused ? 2 : 1))
                    .environment(\.layoutDirection, .leftToRight)
                Text("Prérempli avec le numéro de votre contrat. Vous pouvez le modifier.")
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
            }

            Button {
                Task { await send() }
            } label: {
                if state == .sending {
                    HStack(spacing: 10) {
                        ProgressView().tint(.white)
                        Text("Envoi en cours…")
                    }
                } else {
                    Text("Demander à être rappelé")
                }
            }
            .buttonStyle(.afaPrimary)
            .disabled(state == .sending || phone.filter(\.isNumber).count < 9)

            Text("Pour l'aide la plus rapide, appelez directement.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
            CallAssistanceButton(kind: .sos)
        }
    }

    private func success(_ confirmation: CallbackConfirmation) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            ZStack {
                Circle().fill(AFAColor.surfaceMuted)
                AFAIconView(icon: .checkCircle, size: 32).foregroundStyle(AFAColor.statusActive)
            }
            .frame(width: 72, height: 72)
            Text("Demande de rappel envoyée")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            Text("Un agent vous rappelle au **\(AFAFormat.isolated(confirmation.phone))**.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
            Text("[Exemple] Délai estimé : environ \(confirmation.estimatedDelayMinutes) minutes.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textSecondary)
            Text("Gardez votre téléphone près de vous. Si personne ne vous rappelle, appelez l'assistance.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            Button("Fermer", action: onClose)
                .buttonStyle(.afaPrimary)
            CallAssistanceButton(kind: .secondary)
        }
    }

    private var failure: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("La demande de rappel n'est pas partie")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            Text("Votre numéro est gardé. Appelez l'assistance maintenant : c'est le plus sûr.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            CallAssistanceButton(kind: .sos)
            Button("Réessayer") { Task { await send() } }
                .buttonStyle(.afaSecondary)
        }
    }

    private func send() async {
        focused = false
        state = .sending
        do {
            let confirmation = try await model.services.assistance.requestCallback(phone: phone)
            state = .sent(confirmation)
        } catch {
            state = .failed
        }
    }
}

#Preview("Être rappelé") {
    NavigationStack { CallbackView(onClose: {}) }
        .environment(AppModel())
}

#Preview("Être rappelé · échec") {
    NavigationStack { CallbackView(onClose: {}) }
        .environment(AppModel(scenario: .errors))
}
