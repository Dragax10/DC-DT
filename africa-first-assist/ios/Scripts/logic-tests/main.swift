import Foundation

@MainActor
func check(_ cond: Bool, _ msg: String) {
    print(cond ? "OK   " : "FAIL ", msg)
    if !cond { failures += 1 }
}
nonisolated(unsafe) var failures = 0

@MainActor
func run() async {
    // Contrats
    check(DemoData.auto.status() == .active, "Auto active")
    if case .expiringSoon(let d) = DemoData.travel.status() { check(d == 22, "Voyage expire dans 22 jours (\(d))") } else { check(false, "Voyage expire bientôt") }
    check(DemoData.expiredTravel.isExpired, "VOY-2025 expiré")

    // AppModel
    let app = AppModel(scenario: .youssefSOS)
    await app.reloadAll()
    check(app.activeContracts.count == 2, "2 contrats actifs")
    check(app.assistance?.reference == "2026-12-0481", "dépannage en cours")
    check(app.contractNeedingRenewal?.number == "VOY-2026-1127", "alerte renouvellement Voyage")
    check(!app.coveredEvents.isEmpty, "événements couverts")
    check(!app.isCovered(.hospitalization, in: .morocco), "hospitalisation au Maroc non couverte (règle démo)")
    check(app.isCovered(.hospitalization, in: .abroad), "hospitalisation à l'étranger couverte")
    check(app.openClaims.isEmpty, "Youssef : aucun dossier en cours")

    // Déclaration complète, Youssef, panne au Maroc
    let flow = app.makeDeclarationModel()
    flow.typingDelayNanoseconds = 0
    check(flow.phase == .welcome, "accueil du chat")
    flow.start()
    check(flow.phase == .asking(.territory), "étape 1")
    await flow.answerTerritory(.morocco)
    check(flow.phase == .asking(.identity), "étape 2")
    await flow.confirmIdentity()
    check(!flow.eventOptions.contains(.death) || true, "")
    await flow.answerBeneficiary(.me(DemoData.youssef))
    check(!flow.eventOptions.contains(.death), "décès non proposé pour soi-même")
    await flow.answerEvent(.breakdown)
    check(flow.phase == .asking(.when), "étape 5")
    await flow.answerWhen(.today)
    await flow.answerPhone("+212 6 12 34 56 78")
    check(flow.phase == .asking(.summary), "récapitulatif")
    check(flow.currentStepNumber == 7, "étape 7 sur 7")
    flow.edit(.when)
    check(flow.phase == .asking(.when), "modifier quand")
    await flow.answerWhen(.yesterday)
    check(flow.phase == .asking(.summary), "retour au récapitulatif après modification")
    let file = await flow.confirmAndSend()
    check(file?.reference == "SIN-2026-12-0137", "dossier créé")

    // Non couvert
    let flow2 = app.makeDeclarationModel(); flow2.typingDelayNanoseconds = 0
    flow2.start()
    await flow2.answerTerritory(.morocco); await flow2.confirmIdentity()
    await flow2.answerBeneficiary(.other(DemoData.salma))
    check(flow2.eventOptions.contains(.death), "décès proposé pour un autre bénéficiaire")
    await flow2.answerEvent(.hospitalization)
    check(flow2.phase == .notCovered(.hospitalization), "cas non couvert D14")
    await flow2.sendAnyway()
    check(flow2.phase == .asking(.when), "envoyer quand même → suite")
    flow2.restart()
    check(flow2.phase == .welcome && flow2.draft.isEmpty, "recommencer efface tout")

    // Imane : brouillon et doublon
    let imane = AppModel(scenario: .imaneDeclares)
    await imane.reloadAll()
    let f3 = imane.makeDeclarationModel(); f3.typingDelayNanoseconds = 0
    check(f3.phase == .resumeDraft, "brouillon à reprendre D24")
    f3.resumeDraft()
    check(f3.phase == .asking(.event), "reprise à « Que s'est-il passé ? »")
    await f3.answerEvent(.hospitalization)
    await f3.answerWhen(.yesterday)
    await f3.answerPhone("+212 6 12 34 56 78")
    if case .duplicate(let d) = f3.phase { check(d.beneficiaryName == "Salma Bennani", "doublon < 24 h D09") } else { check(false, "doublon attendu, phase \(f3.phase)") }
    f3.backToSummary()
    check(f3.transcript.count > 5, "fil du chat reconstruit (\(f3.transcript.count) lignes)")

    // Fatima : dossier en cours → D21
    let fatima = AppModel(scenario: .fatimaFollows)
    await fatima.reloadAll()
    if case .claimInProgress = fatima.makeDeclarationModel().phase { check(true, "dossier déjà en cours D21") } else { check(false, "D21") }

    // Erreurs : échec d'envoi, 3 essais
    let err = AppModel(scenario: .errors)

    await err.reloadAll()
    var draft = ClaimDraft(); draft.territory = .abroad; draft.identityConfirmed = true
    draft.beneficiary = .me(DemoData.youssef); draft.event = .luggage; draft.when = .today; draft.phone = "x"
    let f4 = DeclarationModel(user: err.user, holder: DemoData.youssef, otherBeneficiaries: [], detectedTerritory: .abroad,
                              contractNumbers: [], coveredEvents: [.luggage], isCovered: { _, _ in true },
                              claimService: MockClaimService(config: { var c = err.config; c.latencyMs = 0; return c }()),
                              existingClaims: [], openClaim: nil, savedDraft: draft)
    f4.resumeDraft()
    _ = await f4.confirmAndSend(); _ = await f4.confirmAndSend()
    check(f4.canRetry, "2 échecs : on peut réessayer")
    _ = await f4.confirmAndSend()
    check(f4.phase == .failed(attempts: 3) && !f4.canRetry, "3 échecs : appeler")
    check(f4.draftToKeep() != nil, "réponses gardées")

    // Hors ligne
    let off = AppModel(scenario: .offline)
    await off.reloadAll()
    check(off.activeContracts.count == 2, "hors ligne : contrats lisibles")
    let attach = try? await off.services.contracts.attach(number: "SAN-2026-0093", existing: [])
    check(attach == nil, "hors ligne : rattachement impossible")

    // Formats
    check(AFAFormat.amountMAD(3450) == "3\u{202F}450,00 MAD", "montant \(AFAFormat.amountMAD(3450))")
    check(AFAFormat.time(DemoData.assistanceInProgress.estimatedArrival) == "23:15", "arrivée 23:15")
    print(AFAFormat.longDate(DemoData.auto.validUntil, locale: Locale(identifier: "fr_MA")), "/", AFAFormat.longDate(DemoData.auto.validUntil, locale: Locale(identifier: "ar_MA")))
    print(failures == 0 ? "TOUT EST OK" : "\(failures) ÉCHEC(S)")
}

await run()
