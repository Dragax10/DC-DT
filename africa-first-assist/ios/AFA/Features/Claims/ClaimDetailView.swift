import SwiftUI

/// Dossier sinistre (D20) : statut, étape actuelle, prochaine étape, délai ; pièce demandée (D20b) ;
/// dossier clos remboursé (D19) ou refusé (D19b). Les dossiers sinistre gardent leurs étapes.
struct ClaimDetailView: View {
    let reference: String
    @Environment(AppModel.self) private var model
    @Environment(\.locale) private var locale
    @State private var showsUpload = false
    @State private var documentPostponed = false

    var body: some View {
        Group {
            if let claim = model.claim(reference) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        header(claim)
                        switch claim.state {
                        case .inProgress(let step, let total):
                            progress(claim, step: step, total: total)
                            if let doc = claim.requestedDocument { requested(doc, claim: claim) }
                            if let message = claim.advisorMessage { advisor(message) }
                        case .reimbursed(let amount, let on):
                            reimbursed(amount: amount, on: on)
                            timeline(claim.steps)
                            documents(claim)
                        case .refused(let reason, _):
                            refused(reason: reason, claim: claim)
                            timeline(claim.steps)
                            documents(claim)
                        }
                        help
                    }
                    .padding(AFASpacing.screen)
                    .padding(.bottom, AFATabBar.reservedHeight)
                }
                .sheet(isPresented: $showsUpload) {
                    DocumentUploadView(claim: claim) { showsUpload = false }
                        .environment(model)
                        .environment(\.locale, locale)
                }
                .task {
                    // Fatima : la notification « Une pièce est demandée » descend après 2 s (S3).
                    guard model.config.showRequestedDocumentNotification, claim.requestedDocument?.isSent == false else { return }
                    try? await Task.sleep(nanoseconds: 2_000_000_000)
                    model.showToast(.info, "Une pièce est demandée : **le certificat d'hospitalisation.**")
                }
            } else {
                MessageState(icon: .search, title: "Dossier introuvable",
                             message: "Vérifiez la référence ou appelez l'assistance.")
                    .padding(AFASpacing.screen)
            }
        }
        .afaPushedScreen("Mon dossier")
    }

    private func header(_ claim: ClaimFile) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            ClaimStateBadge(state: claim.state)
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(LocalizedStringKey(claim.event.title))
                        .afaFont(.screenTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                        .accessibilityAddTraits(.isHeader)
                    Text("Pour \(claim.beneficiaryName) · déclaré le \(AFAFormat.shortDate(claim.declaredAt, locale: locale))")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
                if let illustration = claim.event.illustration {
                    Image(illustration).resizable().scaledToFit()
                        .frame(width: 72, height: 72)
                        .accessibilityHidden(true)
                }
            }
            HStack {
                Text("Référence \(AFAFormat.isolated(claim.reference))")
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
                Spacer()
                Button {
                    copyToPasteboard(claim.reference, model: model)
                } label: {
                    AFAButtonLabel("Copier", icon: .contentCopy)
                }
                .buttonStyle(.afaLink)
                .accessibilityLabel(Text("Copier la référence"))
            }
        }
        .afaCard()
    }

    private func progress(_ claim: ClaimFile, step: Int, total: Int) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Étape \(step) sur \(total)")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            timelineRows(claim.steps)
            AFADivider()
            if let next = claim.nextStep {
                InfoRow(label: "Prochaine étape", value: Text(LocalizedStringKey(next)))
            }
            if let delay = claim.delay {
                InfoRow(label: "Délai", value: Text(LocalizedStringKey(delay)))
            }
        }
        .afaCard()
    }

    private func timeline(_ steps: [ClaimStep]) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Étapes")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            timelineRows(steps)
        }
        .afaCard()
    }

    private func timelineRows(_ steps: [ClaimStep]) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(Array(steps.enumerated()), id: \.element.id) { index, step in
                HStack(alignment: .top, spacing: 14) {
                    VStack(spacing: 0) {
                        ZStack {
                            Circle()
                                .fill(step.status == .upcoming ? AFAColor.surface : AFAColor.accent)
                                .overlay(Circle().strokeBorder(step.status == .upcoming ? AFAColor.divider : AFAColor.accent, lineWidth: 2))
                            if step.status == .done {
                                AFAIconView(icon: .check, size: 14, scalesWithText: false).foregroundStyle(.white)
                            }
                        }
                        .frame(width: 22, height: 22)
                        if index < steps.count - 1 {
                            Rectangle()
                                .fill(step.status == .done ? AFAColor.accent : AFAColor.divider)
                                .frame(width: 2)
                                .frame(minHeight: 28)
                        }
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text(LocalizedStringKey(step.title))
                            .afaFont(step.status == .current ? .bodyStrong : .body)
                            .foregroundStyle(step.status == .upcoming ? AFAColor.textSecondary : AFAColor.textPrimary)
                        if let date = step.date {
                            Text(verbatim: "\(AFAFormat.shortDate(date, locale: locale)) · \(AFAFormat.time(date))")
                                .afaFont(.secondary)
                                .foregroundStyle(AFAColor.textSecondary)
                        }
                    }
                    .padding(.bottom, 16)
                }
                .accessibilityElement(children: .combine)
                .accessibilityValue(stepValue(step.status))
            }
        }
    }

    private func stepValue(_ status: ClaimStep.Status) -> Text {
        switch status {
        case .done: return Text("terminée")
        case .current: return Text("en cours")
        case .upcoming: return Text("à venir")
        }
    }

    @ViewBuilder private func requested(_ doc: RequestedDocument, claim: ClaimFile) -> some View {
        if doc.isSent {
            HStack(spacing: 10) {
                AFAIconView(icon: .checkCircle).foregroundStyle(AFAColor.statusActive)
                Text("Pièce envoyée. Votre chargée la vérifie.")
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
            }
            .afaCard()
        } else {
            VStack(alignment: .leading, spacing: 14) {
                HStack(spacing: 10) {
                    ZStack {
                        Circle().fill(AFAColor.navy)
                        AFAIconView(icon: .priorityHigh, size: 20, scalesWithText: false).foregroundStyle(.white)
                    }
                    .frame(width: 36, height: 36)
                    Text("Une pièce est demandée")
                        .afaFont(.sectionTitle)
                        .foregroundStyle(AFAColor.textPrimary)
                }
                labelled("Quoi", doc.what)
                labelled("Pourquoi", doc.why)
                labelled("Comment", doc.how)
                Button { showsUpload = true } label: {
                    AFAButtonLabel("Envoyer la pièce", icon: .uploadFile)
                }
                .buttonStyle(.afaPrimary)
                .disabled(model.isOffline)
                if model.isOffline {
                    Text("L'envoi reviendra avec le réseau.")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                }
                if documentPostponed {
                    Text("D'accord. La pièce reste demandée : vous pourrez l'envoyer plus tard depuis ce dossier.")
                        .afaFont(.secondary)
                        .foregroundStyle(AFAColor.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                } else {
                    Button("Je ne l'ai pas encore") { withAnimation { documentPostponed = true } }
                        .buttonStyle(.afaSecondary)
                }
            }
            .afaCard()
        }
    }

    private func labelled(_ label: LocalizedStringKey, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .afaFont(.status)
                .foregroundStyle(AFAColor.textSecondary)
            Text(LocalizedStringKey(value))
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }

    private func advisor(_ message: AdvisorMessage) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Message de votre chargée")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
            VStack(alignment: .leading, spacing: 6) {
                Text(LocalizedStringKey(message.author))
                    .afaFont(.status)
                    .foregroundStyle(AFAColor.textSecondary)
                Text(LocalizedStringKey(message.text))
                    .afaFont(.body)
                    .foregroundStyle(AFAColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(verbatim: "\(AFAFormat.shortDate(message.date, locale: locale)) · \(AFAFormat.time(message.date))")
                    .afaFont(.secondary)
                    .foregroundStyle(AFAColor.textSecondary)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AFAColor.surfaceMuted, in: BubbleShape(role: .assistant))
            .accessibilityElement(children: .combine)
        }
        .afaCard()
    }

    private func reimbursed(amount: Int, on date: Date) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Remboursé")
                .afaFont(.status)
                .foregroundStyle(AFAColor.textSecondary)
            Text(verbatim: AFAFormat.amountMAD(amount))
                .afaFont(.display)
                .foregroundStyle(AFAColor.textPrimary)
                .environment(\.layoutDirection, .leftToRight)
            Text("Versé le \(AFAFormat.shortDate(date, locale: locale)) sur votre compte.")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
        }
        .afaCard()
        .accessibilityElement(children: .combine)
    }

    private func refused(reason: String, claim: ClaimFile) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Ce dossier n'est pas pris en charge")
                .afaFont(.sectionTitle)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Text(LocalizedStringKey(reason))
                .afaFont(.body)
                .foregroundStyle(AFAColor.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
            Text("Une question sur cette décision ? Un agent vous explique par téléphone.")
                .afaFont(.secondary)
                .foregroundStyle(AFAColor.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            CallAssistanceButton(kind: .primary)
            Button("Voir mon contrat") {
                model.open(.contractDetail(claim.contractNumber), in: .contracts)
            }
            .buttonStyle(.afaSecondary)
        }
        .afaCard()
    }

    @ViewBuilder private func documents(_ claim: ClaimFile) -> some View {
        if !claim.documents.isEmpty {
            VStack(alignment: .leading, spacing: 8) {
                SectionHeader(title: "Documents")
                ActionList(items: claim.documents.map { doc in
                    ActionItem(icon: .description, title: LocalizedStringKey(doc.title), subtitle: "PDF") {
                        model.showToast(.info, "Démo : **pas de fichier joint** à ce document.")
                    }
                })
            }
        }
    }

    private var help: some View {
        HStack {
            Text("Une question ?")
                .afaFont(.body)
                .foregroundStyle(AFAColor.textSecondary)
            Button("Appeler l'assistance") { model.isSOSSheetPresented = true }
                .buttonStyle(.afaLinkOnBackground)
        }
    }
}

#Preview("Dossier en cours · pièce demandée") {
    NavigationStack { ClaimDetailView(reference: "SIN-2026-12-0129") }
        .environment({ let m = AppModel(scenario: .fatimaFollows); m.claims = .loaded([DemoData.claimInProgress]); return m }())
}

#Preview("Dossier remboursé") {
    NavigationStack { ClaimDetailView(reference: "SIN-2026-07-0052") }
        .environment({ let m = AppModel(); m.claims = .loaded([DemoData.claimReimbursed]); return m }())
}

#Preview("Dossier refusé") {
    NavigationStack { ClaimDetailView(reference: "SIN-2026-04-0017") }
        .environment({ let m = AppModel(); m.claims = .loaded([DemoData.claimRefused]); return m }())
}
