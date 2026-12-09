import SwiftUI

/// Chat SOS (S04) : un assistant, une question à la fois, « Appeler » toujours en haut.
/// Le chat ne ralentit jamais l'aide : à chaque étape, l'appel reste à un geste.
struct SOSChatView: View {
    var onClose: () -> Void
    var onCallback: () -> Void
    @Environment(AppModel.self) private var model
    @State private var step: Step = .safety
    @State private var answers: [LocalizedStringKey] = []
    @State private var isTyping = false

    enum Step: Int { case safety, what, whereAbout, done, urgent }

    var body: some View {
        VStack(spacing: 0) {
            pinnedCall
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        transcript
                        if isTyping { TypingIndicator() }
                        Color.clear.frame(height: 1).id("bottom")
                    }
                    .padding(AFASpacing.screen)
                }
                .onChange(of: answers.count) { _, _ in
                    withAnimation { proxy.scrollTo("bottom", anchor: .bottom) }
                }
            }
            if !isTyping { replies }
        }
        .background(AFAColor.background.ignoresSafeArea())
        .navigationTitle(Text("Chat d'assistance"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(AFAColor.surface, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    private var pinnedCall: some View {
        VStack(spacing: 6) {
            CallAssistanceButton(kind: .sos)
            Text("Le plus rapide : un agent répond 24 h/24.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
        }
        .padding(.horizontal, AFASpacing.screen)
        .padding(.vertical, 12)
        .background(AFAColor.surface)
        .overlay(alignment: .bottom) { AFADivider() }
    }

    @ViewBuilder private var transcript: some View {
        ChatBubble(role: .assistant, text: Text("Bonjour, je suis l'assistant AFA. Êtes-vous en sécurité ?"))
        if answers.count > 0 { ChatBubble(role: .user, text: Text(answers[0])) }
        if step == .urgent {
            ChatBubble(role: .assistant, text: Text("Appelez l'assistance maintenant avec le bouton en haut. Si quelqu'un est blessé, appelez aussi le 15."))
        }
        if step.rawValue >= Step.what.rawValue && step != .urgent {
            ChatBubble(role: .assistant, text: Text("Que se passe-t-il ?"))
        }
        if answers.count > 1 { ChatBubble(role: .user, text: Text(answers[1])) }
        if step.rawValue >= Step.whereAbout.rawValue && step != .urgent {
            ChatBubble(role: .assistant, text: Text("Où êtes-vous ?"))
        }
        if answers.count > 2 { ChatBubble(role: .user, text: Text(answers[2])) }
        if step == .done {
            ChatBubble(role: .assistant, text: Text("Merci. Pour être aidé le plus vite, appelez l'assistance avec le bouton en haut. Vous pouvez aussi demander à être rappelé."))
            Button(action: onCallback) {
                AFAButtonLabel("Être rappelé", icon: .phoneCallback)
            }
            .buttonStyle(.afaSecondary)
        }
    }

    @ViewBuilder private var replies: some View {
        let options: [QuickReply] = {
            switch step {
            case .safety:
                return [QuickReply(id: "safe", title: "Oui, je suis en sécurité"),
                        QuickReply(id: "unsafe", title: "Non, j'ai besoin d'aide tout de suite")]
            case .what:
                return [QuickReply(id: "breakdown", title: "Panne", icon: .carRepair),
                        QuickReply(id: "accident", title: "Accident", icon: .carCrash),
                        QuickReply(id: "health", title: "Problème de santé", icon: .localHospital),
                        QuickReply(id: "other", title: "Autre chose")]
            case .whereAbout:
                return [QuickReply(id: "morocco", title: "Au Maroc", icon: .myLocation,
                                   isSuggestion: model.config.detectedTerritory == .morocco),
                        QuickReply(id: "abroad", title: "À l'étranger", icon: .public,
                                   isSuggestion: model.config.detectedTerritory == .abroad)]
            case .done, .urgent:
                return []
            }
        }()
        if !options.isEmpty {
            QuickReplies(replies: options) { reply in answer(reply) }
                .padding(AFASpacing.screen)
                .background(AFAColor.background)
        }
    }

    private func answer(_ reply: QuickReply) {
        answers.append(reply.title)
        if reply.id == "unsafe" {
            step = .urgent
            return
        }
        isTyping = true
        Task {
            try? await Task.sleep(nanoseconds: 600_000_000)
            isTyping = false
            switch step {
            case .safety: step = .what
            case .what: step = .whereAbout
            case .whereAbout: step = .done
            case .done, .urgent: break
            }
        }
    }
}

#Preview("Chat SOS") {
    NavigationStack { SOSChatView(onClose: {}, onCallback: {}) }
        .environment(AppModel())
}
