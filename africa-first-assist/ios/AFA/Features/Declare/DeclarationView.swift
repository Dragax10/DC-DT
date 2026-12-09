import SwiftUI

/// Déclarer un sinistre (UF2), en chat façon Lemonade.
/// Une question à la fois, « Étape n sur 7 », réponses en un toucher, « Modifier » partout.
/// Rien n'est envoyé avant « Confirmer et envoyer ». SOS compact toujours en haut.
struct DeclarationView: View {
    @Environment(AppModel.self) private var model
    @State private var flow: DeclarationModel?

    var body: some View {
        Group {
            if let flow {
                DeclarationChat(flow: flow)
            } else {
                AFAColor.background.ignoresSafeArea()
            }
        }
        .onAppear {
            if flow == nil { flow = model.makeDeclarationModel() }
        }
    }
}

private struct DeclarationChat: View {
    @Bindable var flow: DeclarationModel
    @Environment(AppModel.self) private var model
    @Environment(\.locale) private var locale
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var sosPresented = false
    @State private var confirmQuit = false
    @State private var confirmRestart = false
    @State private var showsDatePicker = false
    @State private var pickedDate = DemoClock.now
    @State private var editingPhone = false
    @State private var phoneText = ""

    var body: some View {
        VStack(spacing: 0) {
            topBar
            if flow.isDeathFlow, !isFinished { deathCallBar }
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        ForEach(flow.transcript) { line in
                            lineView(line)
                        }
                        if flow.isTyping { TypingIndicator() }
                        phaseContent
                            .padding(.top, 6)
                        Color.clear.frame(height: 1).id("bottom")
                    }
                    .padding(AFASpacing.screen)
                    .animation(.easeOut(duration: 0.25), value: flow.transcript.count)
                }
                .scrollDismissesKeyboard(.interactively)
                .onChange(of: flow.phase) { _, _ in
                    withAnimation { proxy.scrollTo("bottom", anchor: .bottom) }
                }
                .onChange(of: flow.isTyping) { _, _ in
                    withAnimation { proxy.scrollTo("bottom", anchor: .bottom) }
                }
            }
        }
        .background(AFAColor.background.ignoresSafeArea())
        .sosFlow(isPresented: $sosPresented)
        .confirmationDialog(Text("Quitter la déclaration ?"), isPresented: $confirmQuit, titleVisibility: .visible) {
            Button("Quitter et garder le brouillon") { quit() }
            Button("Continuer la déclaration", role: .cancel) {}
        } message: {
            Text("Rien n'a été envoyé. Vos réponses sont gardées : vous pourrez reprendre plus tard.")
        }
        .confirmationDialog(Text("Recommencer la déclaration ?"), isPresented: $confirmRestart, titleVisibility: .visible) {
            Button("Recommencer") { flow.restart() }
            Button("Annuler", role: .cancel) {}
        } message: {
            Text("Rien n'a été envoyé. Vos réponses seront effacées.")
        }
        .sheet(isPresented: $showsDatePicker) { datePickerSheet }
    }

    private var isFinished: Bool {
        if case .sent = flow.phase { return true }
        return false
    }

    private var isLocked: Bool {
        switch flow.phase {
        case .sending, .sent: return true
        default: return false
        }
    }

    // MARK: Barre du haut

    private var topBar: some View {
        VStack(spacing: 8) {
            HStack(spacing: 4) {
                Button {
                    if isFinished || flow.draft.isEmpty { quit() } else { confirmQuit = true }
                } label: {
                    AFAIconView(icon: .close)
                        .foregroundStyle(AFAColor.textPrimary)
                        .frame(width: 48, height: 48)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("Quitter la déclaration"))

                Text("Déclarer un sinistre")
                    .afaFont(.actionRow)
                    .foregroundStyle(AFAColor.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .accessibilityAddTraits(.isHeader)
                Spacer(minLength: 4)
                if !flow.draft.isEmpty && !isLocked {
                    Button { confirmRestart = true } label: {
                        AFAIconView(icon: .restartAlt)
                            .foregroundStyle(AFAColor.textPrimary)
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Text("Recommencer"))
                }
                CompactSOSButton { sosPresented = true }
            }
            .padding(.horizontal, 8)
            .dynamicTypeSize(...DynamicTypeSize.xxLarge)

            if let step = flow.currentStepNumber {
                StepLabel(step: step, total: DeclarationStep.total)
                    .padding(.horizontal, AFASpacing.screen)
                    .padding(.bottom, 4)
            }
        }
        .padding(.bottom, 8)
        .background(AFAColor.surface.ignoresSafeArea(edges: .top))
        .overlay(alignment: .bottom) { AFADivider() }
    }

    /// Parcours décès : appel et rappel visibles dès le début, ton calme, pas de minuteur.
    private var deathCallBar: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Un agent peut vous accompagner par téléphone, maintenant ou plus tard.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 10) {
                CallAssistanceButton(title: "Appeler", kind: .primary)
                Button { sosPresented = true } label: { Text("Être rappelé") }
                    .buttonStyle(.afaSecondary)
            }
        }
        .padding(.horizontal, AFASpacing.screen)
        .padding(.vertical, 12)
        .background(AFAColor.surfaceMuted)
    }

    // MARK: Lignes du chat

    @ViewBuilder private func lineView(_ line: ChatLine) -> some View {
        switch line {
        case .welcome(let firstName):
            ChatBubble(role: .assistant, text: Text("Bonjour \(firstName). Je vais vous aider à déclarer ce qui s'est passé."))
            ChatBubble(role: .assistant, text: Text("**Rien n'est envoyé avant votre confirmation.** Vous pouvez modifier une réponse ou recommencer à tout moment."))
        case .question(let step, let deathTone):
            ChatBubble(role: .assistant, text: questionText(step, deathTone: deathTone))
        case .answer(let step):
            ChatBubble(role: .user, text: answerText(step), onEdit: isLocked ? nil : { flow.edit(step) })
        case .deathCondolence:
            ChatBubble(role: .assistant, text: Text("Nous sommes désolés pour votre perte. Prenez votre temps : rien ne presse. Un agent peut aussi vous aider par téléphone."))
        case .editing:
            HStack {
                Text("Vous modifiez une réponse.")
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
                Spacer()
                Button("Annuler") { flow.cancelEditing() }
                    .buttonStyle(.afaLinkOnBackground)
            }
        }
    }

    private func questionText(_ step: DeclarationStep, deathTone: Bool) -> Text {
        switch step {
        case .territory: return Text("Où êtes-vous ?")
        case .identity: return Text("Voici ce que nous savons de vous. C'est bien vous ?")
        case .beneficiary: return Text("Pour qui faites-vous cette déclaration ?")
        case .event: return Text("Que s'est-il passé ?")
        case .when:
            return deathTone ? Text("Quand est-ce arrivé ? Prenez votre temps.") : Text("Quand est-ce arrivé ?")
        case .phone: return Text("Sur quel numéro pouvons-nous vous joindre ?")
        case .summary: return Text("Voici votre déclaration. Vérifiez-la avant de l'envoyer.")
        }
    }

    private func answerText(_ step: DeclarationStep) -> Text {
        let d = flow.draft
        switch step {
        case .territory:
            return d.territory == .abroad ? Text("À l'étranger") : Text("Au Maroc")
        case .identity:
            return Text("Oui, c'est moi")
        case .beneficiary:
            guard let b = d.beneficiary else { return Text(verbatim: "") }
            return b.isMe ? Text("Moi") : Text(verbatim: b.beneficiary.fullName)
        case .event:
            return Text(LocalizedStringKey(d.event?.title ?? ""))
        case .when:
            switch d.when {
            case .today: return Text("Aujourd'hui")
            case .yesterday: return Text("Hier")
            case .date(let date): return Text(verbatim: AFAFormat.longDate(date, locale: locale))
            case .none: return Text(verbatim: "")
            }
        case .phone:
            return Text(verbatim: AFAFormat.isolated(d.phone ?? ""))
        case .summary:
            return Text(verbatim: "")
        }
    }

    // MARK: Contenu selon la phase

    @ViewBuilder private var phaseContent: some View {
        if flow.isTyping {
            EmptyView()
        } else {
            switch flow.phase {
            case .claimInProgress(let file): claimInProgress(file)
            case .resumeDraft: resumeDraft
            case .welcome:
                QuickReplies(replies: [QuickReply(id: "start", title: "Commencer", isProminent: true)]) { _ in
                    flow.start()
                }
            case .asking(let step): input(for: step)
            case .identityMismatch: identityMismatch
            case .notCovered(let event): notCovered(event)
            case .duplicate(let file): duplicate(file)
            case .sending: sending
            case .sent(let file): sent(file)
            case .failed: failed
            }
        }
    }

    @ViewBuilder private func input(for step: DeclarationStep) -> some View {
        switch step {
        case .territory:
            VStack(alignment: .trailing, spacing: 8) {
                QuickReplies(replies: [
                    QuickReply(id: "morocco", title: "Au Maroc", icon: .myLocation,
                               isSuggestion: flow.detectedTerritory == .morocco),
                    QuickReply(id: "abroad", title: "À l'étranger", icon: .public,
                               isSuggestion: flow.detectedTerritory == .abroad),
                ]) { reply in
                    Task { await flow.answerTerritory(reply.id == "abroad" ? .abroad : .morocco) }
                }
                suggestionNote("Suggestion d'après votre position. Vous pouvez choisir l'autre réponse.")
            }
        case .identity:
            identityCard
            QuickReplies(replies: [
                QuickReply(id: "yes", title: "Oui, c'est moi", isProminent: true),
                QuickReply(id: "no", title: "Ce n'est pas moi"),
            ]) { reply in
                if reply.id == "yes" { Task { await flow.confirmIdentity() } } else { flow.rejectIdentity() }
            }
        case .beneficiary:
            QuickReplies(replies: [QuickReply(id: "me", title: "Moi", icon: .person)]
                         + flow.otherBeneficiaries.map { b in
                             QuickReply(id: b.id, title: "\(b.fullName) · \(Text(LocalizedStringKey(b.relation)))", icon: .group)
                         }) { reply in
                Task {
                    if reply.id == "me" {
                        await flow.answerBeneficiary(.me(flow.holder))
                    } else if let b = flow.otherBeneficiaries.first(where: { $0.id == reply.id }) {
                        await flow.answerBeneficiary(.other(b))
                    }
                }
            }
        case .event:
            eventGrid
        case .when:
            QuickReplies(replies: [
                QuickReply(id: "today", title: "Aujourd'hui", icon: .calendarToday),
                QuickReply(id: "yesterday", title: "Hier"),
                QuickReply(id: "other", title: "Autre date"),
            ]) { reply in
                switch reply.id {
                case "today": Task { await flow.answerWhen(.today) }
                case "yesterday": Task { await flow.answerWhen(.yesterday) }
                default: showsDatePicker = true
                }
            }
        case .phone:
            phoneInput
        case .summary:
            summary
        }
    }

    private func suggestionNote(_ text: LocalizedStringKey) -> some View {
        HStack(spacing: 6) {
            AFAIconView(icon: .autoAwesome, size: 18).foregroundStyle(AFAColor.accentOnBackground)
            Text(text)
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    // Étape 2 : l'identité est affichée, jamais redemandée (règle 6).
    private var identityCard: some View {
        VStack(alignment: .leading, spacing: 4) {
            InfoRow(label: "Nom", value: Text(verbatim: flow.user.fullName))
            AFADivider()
            InfoRow(label: "Téléphone", value: Text(verbatim: AFAFormat.isolated(flow.user.phone.display)))
            if !flow.contractNumbers.isEmpty {
                AFADivider()
                InfoRow(label: "Contrats", value: Text(verbatim: flow.contractNumbers.map(AFAFormat.isolated).joined(separator: " · ")))
            }
        }
        .afaCard()
    }

    // Étape 4 : seulement les événements couverts, avec les icônes 3D.
    private var eventGrid: some View {
        let columns = typeSize.isAccessibilitySize
            ? [GridItem(.flexible())]
            : [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]
        return VStack(alignment: .leading, spacing: 12) {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(flow.eventOptions) { event in
                    Button {
                        Task { await flow.answerEvent(event) }
                    } label: {
                        VStack(spacing: 8) {
                            if let illustration = event.illustration {
                                Image(illustration).resizable().scaledToFit()
                                    .frame(width: 64, height: 64)
                                    .accessibilityHidden(true)
                            } else {
                                ZStack {
                                    Circle().fill(AFAColor.surfaceMuted)
                                    AFAIconView(icon: .spa, size: 28).foregroundStyle(AFAColor.textPrimary)
                                }
                                .frame(width: 64, height: 64)
                            }
                            Text(LocalizedStringKey(event.title))
                                .afaFont(.bodyStrong)
                                .foregroundStyle(AFAColor.textPrimary)
                                .multilineTextAlignment(.center)
                                .fixedSize(horizontal: false, vertical: true)
                            Text(LocalizedStringKey(event.category.title))
                                .afaFont(.secondary)
                                .foregroundStyle(AFAColor.textSecondary)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, minHeight: 140)
                        .background(AFAColor.surface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .afaCardShadow()
                        .contentShape(RoundedRectangle(cornerRadius: 20))
                    }
                    .buttonStyle(CardPressStyle())
                    .accessibilityElement(children: .combine)
                }
            }
            Text("Seuls les événements couverts par vos contrats sont proposés. Autre chose ? Appelez l'assistance avec le bouton SOS.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // Étape 6 : numéro prérempli, modifiable.
    @ViewBuilder private var phoneInput: some View {
        if editingPhone {
            VStack(alignment: .trailing, spacing: 10) {
                TextField(text: $phoneText) { Text("Votre numéro") }
                    .keyboardType(.phonePad)
                    .textContentType(.telephoneNumber)
                    .afaFont(.actionRow)
                    .padding(.horizontal, 16)
                    .frame(minHeight: 56)
                    .background(AFAColor.surface, in: RoundedRectangle(cornerRadius: AFARadius.field, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: AFARadius.field).strokeBorder(AFAColor.accent, lineWidth: 2))
                    .environment(\.layoutDirection, .leftToRight)
                Button("Valider ce numéro") {
                    editingPhone = false
                    Task { await flow.answerPhone(phoneText) }
                }
                .buttonStyle(.afaPrimary)
                .disabled(phoneText.filter(\.isNumber).count < 9)
            }
        } else {
            QuickReplies(replies: [
                QuickReply(id: "confirm", title: "\(flow.user.phone.display) · c'est bien ce numéro", isProminent: true),
                QuickReply(id: "other", title: "Utiliser un autre numéro"),
            ]) { reply in
                if reply.id == "confirm" {
                    Task { await flow.answerPhone(flow.user.phone.display) }
                } else {
                    phoneText = flow.draft.phone ?? flow.user.phone.display
                    editingPhone = true
                }
            }
        }
    }

    // Étape 7 : récapitulatif, « Modifier » sur chaque ligne.
    private var summary: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 0) {
                summaryRow("Où", .territory)
                summaryRow("Identité", .identity)
                summaryRow("Pour qui", .beneficiary)
                summaryRow("Ce qui s'est passé", .event)
                summaryRow("Quand", .when)
                summaryRow("Téléphone", .phone, last: true)
            }
            .afaCard(padding: 0)

            if flow.draft.sendAnywayNotCovered {
                HStack(alignment: .top, spacing: 8) {
                    AFAIconView(icon: .info, size: 20).foregroundStyle(AFAColor.accentOnBackground)
                    Text("Ce cas ne semble pas couvert par vos contrats. Un gestionnaire étudiera votre déclaration.")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            Text("Rien n'a encore été envoyé.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
            Button {
                Task { await send() }
            } label: {
                AFAButtonLabel("Confirmer et envoyer", icon: .send)
            }
            .buttonStyle(.afaPrimary)
        }
    }

    private func summaryRow(_ label: LocalizedStringKey, _ step: DeclarationStep, last: Bool = false) -> some View {
        VStack(spacing: 0) {
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(label)
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                    answerText(step)
                        .afaFont(.bodyStrong)
                        .foregroundStyle(AFAColor.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityElement(children: .combine)
                Button("Modifier") { flow.edit(step) }
                    .buttonStyle(.afaLink)
                    .accessibilityLabel(Text("Modifier : \(Text(label))"))
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            if !last { AFADivider().padding(.horizontal, 20) }
        }
    }

    // MARK: Contrôles

    private func claimInProgress(_ file: ClaimFile) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Un dossier est déjà en cours")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            Text("\(Text(LocalizedStringKey(file.event.title))) pour \(file.beneficiaryName), déclaré le \(AFAFormat.shortDate(file.declaredAt, locale: locale)). On traite une déclaration à la fois : suivez ce dossier, ou appelez l'assistance pour autre chose.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Button("Voir mon dossier en cours") { openClaim(file) }
                .buttonStyle(.afaPrimary)
            CallAssistanceButton(kind: .secondary)
        }
        .afaCard()
    }

    private var resumeDraft: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Reprendre votre déclaration ?")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            if let saved = flow.draft.savedAt {
                Text("Vous l'aviez commencée le \(AFAFormat.shortDate(saved, locale: locale)) à \(AFAFormat.time(saved)). Vos réponses sont gardées.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Button("Reprendre") { flow.resumeDraft() }
                .buttonStyle(.afaPrimary)
            Button("Recommencer") {
                model.draft = nil
                flow.restart()
            }
            .buttonStyle(.afaSecondary)
        }
        .afaCard()
    }

    private var identityMismatch: some View {
        VStack(alignment: .leading, spacing: 14) {
            ChatBubble(role: .assistant, text: Text("Votre identité ne peut pas être modifiée dans l'application. Appelez l'assistance : un agent vérifie avec vous."))
            CallAssistanceButton(kind: .primary)
            Button("Revenir à la question") { flow.edit(.identity) }
                .buttonStyle(.afaLinkOnBackground)
        }
    }

    private func notCovered(_ event: ClaimEvent) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Ce cas ne semble pas couvert")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            Text(territoryMessage(event))
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Button("Envoyer quand même") { Task { await flow.sendAnyway() } }
                .buttonStyle(.afaPrimary)
            Button("Voir mon contrat") {
                closeKeepingDraft()
                if let number = model.activeContracts.first?.number {
                    model.open(.contractDetail(number), in: .contracts)
                }
            }
            .buttonStyle(.afaSecondary)
            Button("Modifier ma réponse") { flow.backToEvent() }
                .buttonStyle(.afaLink)
        }
        .afaCard()
    }

    private func territoryMessage(_ event: ClaimEvent) -> LocalizedStringKey {
        if flow.draft.territory == .morocco {
            return "D'après vos contrats, « \(Text(LocalizedStringKey(event.title))) » est couvert à l'étranger, pas au Maroc. Vous pouvez quand même envoyer votre déclaration : un gestionnaire l'étudiera."
        }
        return "D'après vos contrats, « \(Text(LocalizedStringKey(event.title))) » n'est pas couvert à l'étranger. Vous pouvez quand même envoyer votre déclaration : un gestionnaire l'étudiera."
    }

    private func duplicate(_ file: ClaimFile) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Déjà déclaré ?")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            Text("Un dossier existe déjà pour **\(file.beneficiaryName)**, déclaré le \(AFAFormat.shortDate(file.declaredAt, locale: locale)) à \(AFAFormat.time(file.declaredAt)) (\(AFAFormat.isolated(file.reference))).")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Button("Ouvrir ce dossier") {
                model.ensureClaim(file)
                openClaim(file)
            }
            .buttonStyle(.afaPrimary)
            CallAssistanceButton(kind: .secondary)
            Button("Revenir au récapitulatif") { flow.backToSummary() }
                .buttonStyle(.afaLink)
        }
        .afaCard()
    }

    // MARK: Envoi

    private var sending: some View {
        HStack(spacing: 12) {
            ProgressView()
            Text("Envoi en cours…")
                .afaFont(.bodyStrong)
                .foregroundStyle(AFAColor.textPrimary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .afaCard()
        .accessibilityElement(children: .combine)
    }

    private func sent(_ file: ClaimFile) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            ZStack {
                Circle().fill(AFAColor.surfaceMuted)
                AFAIconView(icon: .checkCircle, size: 32).foregroundStyle(AFAColor.statusActive)
            }
            .frame(width: 64, height: 64)
            Text("Dossier créé")
                .afaFont(.screenTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .accessibilityAddTraits(.isHeader)
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Référence").afaFont(.secondary).foregroundStyle(AFAColor.textSecondary)
                    Text(verbatim: file.reference)
                        .afaFont(.sectionTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                        .environment(\.layoutDirection, .leftToRight)
                }
                .accessibilityElement(children: .combine)
                Spacer()
                Button { copyToPasteboard(file.reference, model: model) } label: {
                    AFAButtonLabel("Copier", icon: .contentCopy)
                }
                .buttonStyle(.afaSecondaryCompact)
                .accessibilityLabel(Text("Copier la référence"))
            }
            Text("Un SMS de confirmation est envoyé au \(AFAFormat.isolated(flow.draft.phone ?? flow.user.phone.display)).")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            if let next = file.nextStep, let delay = file.delay {
                Text("\(Text(LocalizedStringKey(next))). \(Text(LocalizedStringKey(delay))).")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Button("Suivre mon dossier") { openClaim(file) }
                .buttonStyle(.afaPrimary)
            Button("Retour à l'accueil") {
                model.isDeclarationPresented = false
                model.selectedTab = .home
            }
            .buttonStyle(.afaSecondary)
        }
        .afaCard()
    }

    private var failed: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("L'envoi n'a pas abouti")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            if flow.canRetry {
                Text("Vos réponses sont gardées. Réessayez, ou appelez l'assistance.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                Button("Réessayer") { Task { await send() } }
                    .buttonStyle(.afaPrimary)
                CallAssistanceButton(kind: .secondary)
            } else {
                Text("Après trois essais, le plus sûr est d'appeler. Vos réponses restent gardées en brouillon.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                CallAssistanceButton(kind: .primary)
                Button("Être rappelé") { sosPresented = true }
                    .buttonStyle(.afaSecondary)
            }
        }
        .afaCard()
    }

    private var datePickerSheet: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                DatePicker(selection: $pickedDate, in: ...DemoClock.now, displayedComponents: .date) {
                    Text("Date de l'événement")
                }
                .datePickerStyle(.graphical)
                .environment(\.timeZone, DemoClock.timeZone)
                Button("Valider cette date") {
                    showsDatePicker = false
                    Task { await flow.answerWhen(.date(pickedDate)) }
                }
                .buttonStyle(.afaPrimary)
                Spacer()
            }
            .padding(AFASpacing.screen)
            .navigationTitle(Text("Autre date"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") { showsDatePicker = false }
                }
            }
        }
        .presentationDetents([.large])
    }

    // MARK: Actions

    private func send() async {
        if let file = await flow.confirmAndSend() {
            model.addSubmittedClaim(file)
        }
    }

    private func openClaim(_ file: ClaimFile) {
        model.draft = flow.draftToKeep().flatMap { flow.phase == .sent(file) ? nil : $0 }
        model.isDeclarationPresented = false
        model.claimsPath = [.claimDetail(file.reference)]
        model.selectedTab = .claims
    }

    private func closeKeepingDraft() {
        model.draft = flow.draftToKeep()
        model.isDeclarationPresented = false
    }

    private func quit() {
        closeKeepingDraft()
    }
}

#Preview("Déclaration · Youssef") {
    let model = AppModel(scenario: .youssefSOS)
    model.contracts = .loaded(DemoData.contracts(for: .youssef))
    return DeclarationView().environment(model)
}

#Preview("Déclaration · brouillon d'Imane") {
    let model = AppModel(scenario: .imaneDeclares)
    model.contracts = .loaded(DemoData.contracts(for: .youssef))
    return DeclarationView().environment(model)
}

#Preview("Déclaration · arabe") {
    let model = AppModel(scenario: .youssefSOS)
    model.contracts = .loaded(DemoData.contracts(for: .youssef))
    return DeclarationView().environment(model)
        .environment(\.locale, Locale(identifier: "ar_MA"))
        .environment(\.layoutDirection, .rightToLeft)
}
