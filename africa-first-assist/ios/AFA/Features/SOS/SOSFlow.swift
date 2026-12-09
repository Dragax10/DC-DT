import SwiftUI

/// Couche SOS réutilisable : la feuille, puis l'écran choisi (après l'appel, rappel, chat, position).
/// Posée sur la racine et, avec son propre état, dans le chat de déclaration (SOS compact).
struct SOSFlowModifier: ViewModifier {
    @Binding var isPresented: Bool
    @Environment(AppModel.self) private var model
    @Environment(\.openURL) private var openURL
    @Environment(\.locale) private var locale
    @Environment(\.layoutDirection) private var layoutDirection
    @State private var pending: SOSDestination?
    @State private var destination: SOSDestination?

    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $isPresented, onDismiss: {
                if let pending {
                    destination = pending
                    self.pending = nil
                }
            }) {
                SOSSheet(
                    contractNumber: model.primaryContract?.number,
                    isOffline: model.isOffline,
                    assistancePhone: DemoData.assistancePhone,
                    onCall: {
                        call()
                        pending = .afterCall
                        isPresented = false
                    },
                    onCallback: {
                        pending = .callback
                        isPresented = false
                    },
                    onChat: {
                        pending = .chat
                        isPresented = false
                    },
                    onCopyNumber: { copyToPasteboard($0, model: model) },
                    onClose: { isPresented = false }
                )
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(28)
            }
            .fullScreenCover(item: $destination) { dest in
                SOSDestinationView(initial: dest) { destination = nil }
                    .environment(model)
                    .environment(\.locale, locale)
                    .environment(\.layoutDirection, layoutDirection)
            }
    }

    /// Le SOS est un appel téléphonique (`tel:`). Aucune donnée n'est envoyée par l'app.
    private func call() {
        if let url = DemoData.assistancePhone.telURL { openURL(url) }
    }
}

extension View {
    func sosFlow(isPresented: Binding<Bool>) -> some View {
        modifier(SOSFlowModifier(isPresented: isPresented))
    }
}

/// Conteneur plein écran des étapes SOS, avec sa pile de navigation.
struct SOSDestinationView: View {
    let initial: SOSDestination
    var onClose: () -> Void
    @State private var path: [SOSDestination] = []

    var body: some View {
        NavigationStack(path: $path) {
            screen(initial)
                .navigationDestination(for: SOSDestination.self) { screen($0) }
        }
    }

    @ViewBuilder private func screen(_ dest: SOSDestination) -> some View {
        Group {
            switch dest {
            case .afterCall:
                AfterCallView(onClose: onClose, onOpenSMSLink: { path.append(.locationShare) })
            case .callback:
                CallbackView(onClose: onClose)
            case .chat:
                SOSChatView(onClose: onClose, onCallback: { path.append(.callback) })
            case .locationShare:
                LocationShareView(onClose: onClose)
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: onClose) {
                    AFAIconView(icon: .close)
                        .foregroundStyle(AFAColor.textPrimary)
                        .frame(width: 48, height: 48)
                }
                .accessibilityLabel(Text("Fermer"))
            }
        }
    }
}

/// Bouton « Appeler l'assistance » réutilisable. Le rouge (.sos) seulement dans le contexte SOS.
struct CallAssistanceButton: View {
    enum Kind { case sos, primary, secondary }
    var title: LocalizedStringKey = "Appeler l'assistance"
    var kind: Kind = .primary
    var phone: PhoneNumber = DemoData.assistancePhone
    @Environment(\.openURL) private var openURL

    var body: some View {
        let button = Button {
            if let url = phone.telURL { openURL(url) }
        } label: {
            AFAButtonLabel(title, icon: .call)
        }
        .accessibilityHint(Text("Lance un appel au \(phone.display)"))
        switch kind {
        case .sos: button.buttonStyle(.afaSOS)
        case .primary: button.buttonStyle(.afaPrimary)
        case .secondary: button.buttonStyle(.afaSecondary)
        }
    }
}
