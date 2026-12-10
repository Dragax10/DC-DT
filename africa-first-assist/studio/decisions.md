# Decision log — Africa First Assist — Assistance website & travel insurance flow

| Date | Decision | Decided by | Why | Source |
|------|----------|------------|-----|--------|
| 2026-11-18 | Scope changes from "assistance website + travel insurance flow" to a **mobile app for AFA's clients**. Client has no feature list yet. | Studio lead | Client request relayed by studio lead | Chat instruction, 2026-11-18 |
| 2026-11-18 | Studio produces a **pitch package** before a formal brief: recognition research on AFA, national + international benchmark of insurance/assistance apps, MVP vs next versions, user flows & journeys, stakeholder pitch document. Gate 1 (brief sign-off) still applies before any UI work. | Studio lead | Client needs feature ideas to decide; pitch comes before brief | Chat instruction, 2026-11-18 |
| 2026-11-18 | AI to be built into the app's workflows; target scale **1M+ clients**. | Studio lead | Market trend; product must be worth developing at that scale | Chat instruction, 2026-11-18 |
| 2026-11-18 | Pitch recommends distribution model C: **AFA-branded app + same assistance engine embedded in partner apps** (white-label/SDK). | Studio lead | Only path to 1M+ users; avoids competing with partner apps (My Wafa, MyAXA, RMA, Sanlam Maroc). To test in 2–3 partner interviews. | strategy/2026-11-18-app-features-mvp-roadmap.md |
| 2026-11-18 | Pitch leads AI with **call-centre agent copilot + FR/AR cover assistant** (lower risk). Darija voice stays V2. | Studio lead | Value from day one, helps every case, lower regulatory and delivery risk | strategy/2026-11-18-app-features-mvp-roadmap.md |
| 2026-11-18 | Pitch offers **WhatsApp as an optional complementary channel**, not part of the core scope. | Studio lead | Proven locally (AtlantaSanad) and across Africa | research/2026-11-18-benchmark-apps.md |
| 2026-11-18 | Stakeholder pitch format: **slide deck**. | Studio lead | For the meeting with AFA leadership | Chat, 2026-11-18 |
| 2026-11-19 | **Studio works strictly in the UX designer perimeter.** Pitch materials cover users, journeys, UX flows, screens and states, content, accessibility, Arabic RTL and UX research. Business model, pricing, distribution, tech architecture, AI/model rules, legal and compliance, and call-centre operations are owned by AFA teams: we raise them as questions, never decide or assert them. Technical diagrams kept only as hand-over notes. | Studio lead | Corporate client: respect each team's perimeter | Chat, 2026-11-19 |
| 2026-11-19 | **Concept wireframes allowed before Gate 1**, for the pitch only: greyscale, labelled "concept for discussion", built from the UX flows U00–U08. No high-fidelity UI until AFA signs the brief and the studio lead picks a direction (Gate 2). | Studio lead | Pitch needs to show the experience, not only diagrams | Chat, 2026-11-19 |
| 2026-11-19 | **Two high-fidelity "visual teaser" screens allowed for the pitch** (Home, Help on the way) plus one hero shot, in AFA brand colours, built with the stageshow craft and framing rules. Labelled "one possible direction, for discussion"; this is not Gate 2 (AFA still chooses a direction after research). | Studio lead | Pitch needs a "wow" moment | Chat, 2026-11-19 |
| 2026-11-19 | **AFA's primary brand colour is blue** (#006FB1, with navy #1F4E80 / #305D90). Red (#981222) was wrongly used as primary; corrected in the hi-fi screens and the pitch deck. Red kept only for the SOS button (emergency convention, colour from AFA's palette). | Studio lead | Brand correction from the studio lead | Chat, 2026-11-19 |
| 2026-11-19 | **Visual direction paused; focus on UX deliverables and the pitch.** Pitch to be redesigned in French on a template/skill the studio lead will provide. UX deliverables to be packaged, stored in Resurf (via Claude Code on the studio lead's Mac) and sent by email by the studio lead before the stakeholder meeting (studio drafts, never sends). | Studio lead | Visual ideas need refining first; stakeholders meeting comes first | Chat, 2026-11-19 |

## 2026-11-19 · App design in Claude (Design canvas), internal exploration
- **Decision:** start designing the app screens on a Claude Design canvas (Artifact "Design" type), from this session's brief, personas, flows and wireframes.
- **Who:** studio lead.
- **Why:** keep all project context in one place; standalone Claude Design closes on 14 Dec 2026.
- **Scope:** internal exploration only. Not shared with AFA. Does not pass gate 1 (brief signed) or gate 2 (direction chosen); anything shown to AFA later needs the studio lead's OK.

## 2026-11-26 · Graphic direction C ("Mosaïque") for the kickoff deck, in French
- Decided by: studio lead.
- What: apply Stylescape C "Mosaïque" (zellige-inspired star pattern, light blues, white cards, bold sans titles, uppercase labels) to the meeting slides, and translate the deck into simple French.
- How: AFA blue #006FB1 replaces Stylescape C's blue (#0075BC), which is almost the same; Stylescape C's ink #1E3551 is used for text. The light blues (Ciel, Azur, Lagon) are used only in the pattern, never for text (contrast).
- Why: the meeting is with AFA directors; French for the audience, and a local, recognisable visual identity.
- The English version is kept in pitch/deck-source-en-2026-11-26/.

## 2026-11-26 · Kickoff meeting: listen only, no presentation
- Decided by: studio lead.
- What: the only goal of the meeting is to listen to AFA's business teams and understand them. We don't present the deck; it stays as backup for moments when the discussion stalls.
- Notion intro updated to match.

## 2026-11-26 · Scope after kickoff (AFA)
- Decided by: AFA stakeholders, relayed by the studio lead.
- B2B app first: services, contracts, beneficiaries, fleet, amendments, parent/child contracts. Then a B2B2C app, similar to B2C.
- Priority: a clear SOS flow. Next step: benchmark of 6 assistance apps (Europe, USA), screens and flows.
- Source: meetings/2026-11-26-kickoff-afa.md.

## 2026-11-26 · Focus on individual clients (particuliers)
- Decided by: studio lead.
- What: work first on individual clients, most of whom have no phone or email on file. B2B fleets and large accounts are set aside for now.
- To confirm with AFA: at kickoff they said B2B first.
- Working doc: research/2026-11-26-particuliers-classification.md.

## 2026-11-27 · V1 scope: beneficiaries app (claims, contracts, notifications, SOS timeline)
- Decided by: studio lead, relaying AFA business teams.
- V1 for people covered by travel, health or car assistance: declare and track claims, claims history, contract details, notifications (birthday, guidance, renewal, claim steps, location sharing, provider arrival).
- SOS button is a must. SOS launches a "timeline de la prestation"; the app sends identity, contract and location to the assistance desk automatically (feasibility to discuss with AFA).
- Requirement: guided, clear experience; clear, tested UX patterns.
- Plan: standards, WhatsApp chatbot analysis, flows and journeys, wireframes, stylescapes, UI and handoff.
- Brief rewritten (brief.md), awaiting sign-off (gate 1). Standards: standards.md.

## 2026-11-27 · Claims declared in chat; V1 covers at least the Al Amana chatbot scope
- Decided by: studio lead.
- Claims are classified by event (vehicle, health, travel, death) and place (Morocco or abroad), not by contract.
- Declaration happens in a chat (Lemonade style). Editing an answer and restarting must always be available; the chat must feel reliable and reassuring.
- V1 covers at least what the Al Amana WhatsApp chatbot covers: new request and follow-up, for oneself or a dependant, events illness, accident or injury, hospitalisation, death, duplicate check, summary with reference.
- Account activation is parked for now.
- The studio designs the complete app (all events, Morocco and abroad); AFA picks its MVP from it afterwards.

## 2026-11-27 · Gate 1 passed: brief approved
- Decided by: studio lead ("c'est validé, trace les flows sur Miro").
- brief.md approved. Research and flow design can start. Next: F01 SOS, F02 declare in chat, F03 follow a claim, on the Miro board "Application Mobile AFA".

## 2026-11-27 · Suivi de prestation : étapes et temps restant, la carte en option
- Decided by: studio lead (storyboard J1 review).
- Following a provider is shown as ticked steps plus a time-left countdown, like a delivery tracker. The provider's map is optional, only if AFA receives the provider's position (open question for AFA ops and partners).
- Aligned: brief.md (point 3), F03 flow, journey J1, storyboard J1 frame 4.

## 2026-11-30 · Fixes from the critic review and wireframe set-up
- Decided by: studio, delegated by the studio lead ("make whatever fits the studio logic and write down your whys"). To be checked by the lead with the wireframes.
- SOS: one tap sends a minimal alert at once; questions after, all optional; lock-screen widget needs a 2 s hold; "Annuler ma demande" available.
- A voice-free human channel ("Je ne peux pas téléphoner") drawn everywhere, marked as a proposal for AFA.
- Danger: first question after the alert is a safety check; yes → call emergency services, end of flow.
- Other review fixes applied in the wireframes: exits on every end, missing states, proposals marked, fixed arrival time instead of a ticking countdown, one noun "dossier".
- Wireframes in a new Figma file in the IRIS team, with a kit page copying Figkit's styling (Figkit components are local, not published).
- Whys: wireframes/2026-11-30-choix-et-pourquoi.md. Screen list: wireframes/2026-11-30-ecrans-F01-F03.md.

## 2026-11-30 · Wireframe revision after the lead's Figma notes
- Decided by: studio lead (notes in Figma, plan confirmed in chat).
- SOS is the single entry point for help: one tap sends the alert, then S02 offers Appeler maintenant / Être rappelé / Continuer par chat. The three-button help bar is removed everywhere; "Je ne peux pas téléphoner" is replaced by the chat. Chat stays available during the service; tracking keeps one Chat and one Appeler access for the same request.
- The Al Amana chatbot is the source of truth for the declaration: F02 follows its order (location, ID, who, event, date, phone, duplicate, summary, reference, agent takes over). Anything not in the chatbot is marked as a proposal.
- One generic, optional document step ("Ajouter un document (facultatif)"), marked as a proposal; the chatbot asks for no documents.
- Whys: wireframes/2026-11-30-choix-et-pourquoi.md §5.

## 2026-11-30 · Back to the method: user stories before wireframes
- Decided by: studio lead ("roll back to the methodology").
- User stories written in French in a Notion Kanban board under the project page: "User stories · Application bénéficiaires" (https://app.notion.com/p/428a51fe189881b38c02c282050bb9ea).
- 23 stories (E1 SOS to E8 Sans application) and 5 "À découvrir" cards, sourced only from the brief (27/11), the kickoff (26/11), the chatbot analysis and decisions up to 27/11. Wireframe choices from 30/11 are not carried over.
- The lead reviews, corrects, adds ideas and sketches in the cards. Wireframes resume from the validated stories.

## 2026-11-30 · SOS = an ordinary call to the assistance desk
- Decided by: studio lead (correction).
- The SOS button calls the desk. The app sends no data, and the desk cannot identify who calls, even from the app. During the call, the desk sends the person a location-sharing link and a tracking link.
- Consequences: no claim file is created by the app; tracking opens from the desk's link (in the app if installed, else a web page: proposal to check with AFA IT); arrival is an estimated delay, not a live map. Replaces the 27/11 brief line "the app sends identity, contract and location automatically" and the 30/11 "alert on first tap" choice.
- Lead's notes also recorded: SOS available on every screen (bottom bar); chat answered by AI like the Al Amana chatbot; "for a relative" limited to the contract's beneficiaries; delay estimated from average service times or distance.
- Notion cards updated: US-1, US-11, US-20.

## 2026-11-30 · SOS opens three options
- Decided by: studio lead.
- The SOS button (on every screen) opens three options: Appeler (phone call to the desk), Être rappelé (callback), Chat (AI, like the Al Amana chatbot). The chat is therefore also reachable from the SOS.
- Open for AFA IT: a callback request and the chat both need to reach the desk with at least a phone number, while a plain call carries no data. How does a callback request reach the desk?

## 2026-11-30 · "Déclarer un sinistre" is separate from the SOS
- Decided by: studio lead.
- Declaring a claim is its own entry on the home screen, not part of the SOS. The SOS (call, callback, chat) is for urgent help; its chat is not the claim declaration.
- Chat entry points: "Déclarer un sinistre" (home), an ongoing case, and the SOS chat for urgent help. Notion card US-7 updated and validated.

## 2026-11-30 · Death: adapted path, close to the chatbot
- Decided by: studio lead ("parcours adapté mais pas loin de l'existant").
- Death keeps the Al Amana chatbot steps (one event among four, same questions). Only the tone (sober texts), pace (no timer), human help (call and callback visible at each step) and aftermath (no commercial or personal notifications) are adapted. No separate flow. Notion card US-5 updated and validated.

## 2026-11-30 · Lead's comments on wireframes v2 (Figma page 10)
- Decided by: studio lead (Figma comments).
- Only one request in progress at a time: the "several requests" state (A04) and its proposal are removed.
- Add the entry screens before the tracking screen: the SMS from AFA with the two links, and the location-sharing page.
- The SOS contract-number reminder shows both contracts (Auto and Voyage).

## 2026-11-30 · Wireframes v2 (home and SOS) validated
- Decided by: studio lead ("c'est ok pour moi").
- Figma "AFA · Wireframes", page 10 (36:2): A01, L02, L02 state 2, L01, A02, A03, S01–S04 validated as drawn, including: no bottom bar inside the SOS flow (S03, S04); label "Urgence" under the SOS button; the contract card stays under the "En cours" block; the 4 "Autres actions" (Déclarer un sinistre, Retrouver un dossier, Mes bénéficiaires, Mon attestation).
- Items that depend on AFA stay tagged: position page as web or app, SMS wording, assistance and emergency numbers, callback routing.
- Next: critic review of page 10, then the Sinistres tab (chat declaration, history).

## 2026-11-30 · Critic fixes on wireframes v2 approved
- Decided by: studio lead ("oky").
- Apply now on page 10: callback confirmation and failure screens (blocking), S02 in conditional wording with "Je n'ai pas pu joindre l'assistance", "En danger ?" emergency line at the top of the SOS sheet, one name "SOS" (no "Urgence" label), no "panne" under "Déclarer un sinistre", chat option says it is an automatic assistant, SOS circle no longer hides content.
- To AFA's question list: how a request is linked to the user's account when the call carries no data; what the callback and the chat transmit; international number format and roaming cost.
- Missing states (first launch, no/expired contract, location refused, expired link, no network, unanswered callback, request finished) drawn after the Sinistres tab.

## 2026-12-01 · Lead's choices after the review of pages 11–12
- Decided by: studio lead.
- One declaration at a time: a person cannot open a second claim while one is in progress; "Déclarer un sinistre" then leads to the claim in progress (D09 "C'est un autre sinistre" removed).
- One search field accepts both references (SOS request and claim).
- SOS added to the top bar of the declaration chat (SOS on every screen).
- All other review fixes applied (D20 claim in progress, D14 never blocks sending, duplicate re-check after an edit, identity not editable in the chat, death cases, "Voyage" removed from events, chat states, SOS circle, times, labels).

## 2026-12-01 · Stylescape foundations: keywords, colour, personas
- Decided by: studio lead.
- Brand keywords: Rassurant, Clair, Futuristique, Proche. No zellige or mosaic motif.
- Colour: Bleu AFA #006FB1 (primary, actions), Marine #1F4E80 (titles), Nuit #0B2A45 (text, dark surfaces), Ciel #EAF3FA (backgrounds), Lumière #4DB3E6 (glows only, never text on light), Rouge SOS #981222 (SOS only). Proportions ~60 / 20 / 12 / 5 / 3.
- Personas: Imane 24 (Rabat, voyage, chat), Youssef 38 (Casablanca, auto + voyage, stress), Hassan 62 (Marrakech, Arabic, low vision, calls/SMS). See personas.md.
- Images: AI-generated with transparent background. AFA logo supplied by the lead.
- Next: study 4–5 of the lead's 15 Behance references and produce 2 stylescapes to share with the team (gate 2 follows).

## 2026-12-01 · Two stylescape directions, both themes
- Decided by: studio lead.
- The app has a light and a dark theme; each stylescape shows both. Directions differ by visual language, not by theme: A « Précision » (flat, structured: Clerio, GeoTab) and B « Halo » (glass, halos, blur: Meznt, Soma, Hers).
- Dark theme: links and accents in Lumière #4DB3E6; buttons stay Bleu AFA with white text; SOS keeps #981222 with a light ring (option a, studio's recommendation, read as accepted with "option 1": to confirm).
- Built in Figma « AFA · Wireframes », new page « 20 · Stylescapes ». Logo is a placeholder until the lead sends the file. Images generated with Figma AI.

## 01/12 · Stylescapes recadrés : du style seulement, verre sur dégradés granuleux
- **Décidé par :** le responsable (message vocal, en route).
- **Quoi :** la planche A « Précision » est écartée. Les stylescapes ne montrent plus d'écrans d'app ni de site : seulement le style. Polices, couleurs, personas, matière (verre dépoli sur dégradés granuleux, esprit Apple), quelques composants isolés. Clair, beau, futuriste, simple, qui donne envie. Thèmes clair et sombre toujours requis.
- **Comment :** deux variantes dans cette même famille, pour garder un choix : « Halo » (bleus froids, lumière) et « Aube » (bleu nuit vers une lueur chaude). Construites directement dans Figma (même fichier). Pas de captures envoyées : le responsable vérifie dans Figma. Travail à l'économie.
- **Pourquoi :** une planche de style sert à s'accorder sur l'apparence, pas sur les écrans (skill stylescape). Les écrans ont déjà été validés en wireframes.

## 01/12 · Présentation parties prenantes du 02/12 : cadrage
- **Décidé par :** le responsable.
- Public : sponsor, PO, cheffe technique. Ton net, style présentation de conseil (titres-messages), sans reprendre l'identité d'un cabinet.
- Trame : intro, pourquoi, but ; pour qui (communauté Maroc et MRE, 3 personas, Android/iPhone) ; benchmark (une slide par app avec captures, points forts, limites, pour AFA) ; fonctionnalités et wireframes ; annonce de l'atelier matrice d'impact (Miro, 30 min) ; stylescapes ; prochaines étapes (data existante → authentification ; UI : composants puis tests).
- Benchmark : seulement des apps d'**assistance**. Pas d'apps d'assureurs marocains : le sponsor veut voir la différence avec l'assurance. Aucune app d'assistance marocaine sur l'App Store.
- Contenu écrit avant toute mise en forme : pitch/2026-12-02-contenu-slides.md.

## 01/12 · Présentation du 02/12 : corrections après revue critique
- **Décidé par :** le responsable (« applique les corrections »).
- Benchmark : chaque slide ne garde que ce que ses captures montrent (captures re-choisies : ADAC 02-04, Green Flag 05-07, International SOS 02-03-07, Allyz 01-03, AXA 02-04, Assist America 01-03). Ligne « Limites » ajoutée (captures marketing iOS, aucune app marocaine ou africaine). Colonne « Modèle » remplacée par le nombre d'avis.
- « Ce qui nous différencie : l'arabe et le français » retiré (Assist America le fait déjà).
- Hypothèses marquées comme telles (canaux, personas). Tests utilisateurs ajoutés aux prochaines étapes.
- Arbitrages du studio contre la revue : l'atelier reste avant les stylescapes (ordre du responsable) ; « Chat » sans préciser bot ou humain (question ouverte) ; l'authentification reste en prochaine étape, formulée côté UX.

## 02/12 · User flows à jour et enrichissement de la présentation
- **Décidé par :** le responsable (« mettre en valeur notre job », parcours, application guidée, data au service du client, onglet conseils/actualités).
- User flows refaits à partir des wireframes validés : flows/2026-12-02-user-flows-a-jour.md (UF1 SOS, UF2 Déclarer, UF3 Suivre, UF4 Contrats) et comparaison flows/2026-12-02-flows-vs-wireframes.md. Miro : cadre « User flows à jour · 02/12 », anciens flows conservés et marqués.
- Présentation : ajout des journeys (tableau J1-J5 et courbe J1), des trois principes (guidée, data au service du client, pour tous), des flows UF1-UF3 et de leur évolution, et de l'onglet Aide « compagnon » (proposition).
- Écrans à dessiner en priorité : suivi détaillé, fin du chat SOS, page web de suivi, envoi d'une pièce.

## 02/12 · Prototype cliquable par scénarios
- **Décidé par :** le responsable (option A : prototype Figma sur les wireframes, pour la séance du jour).
- Figma page « 30 · Prototype · scénarios (02/12) » (116:2), menu Démo 118:3526, 5 scénarios (Youssef SOS, Imane déclare, Fatima suit, Hassan contrats, cas d'erreur). Pages 10-12 intactes. Script : prototype/2026-12-02-scenarios-demo.md. Slide « Démo » ajoutée au deck.
- Prototype codé (option B) reporté après le choix du style, pour les tests utilisateurs.

## 02/12 · Stylescapes v3 : deux propositions « wow »
- **Décidé par :** le responsable.
- Proposition 1 : verre dépoli, grain, clair, fonds en dégradés de bleu (reprise et montée en gamme de Halo).
- Proposition 2 : contraste fort, bleu AFA et d'autres couleurs en aplats, centrée sur l'essentiel.
- Toujours : style seulement (pas d'écrans d'app complets), clair et sombre, rouge SOS réservé au SOS, AA. Aube passe en archive.

## 02/12 · Bloc « En cours » : seulement le temps estimé
- Décision (lead, commentaire Figma sur A02) : retirer « Dépanneur en route · Étape 2 sur 4 ». On garde « Arrivée estimée vers… · Délai moyen, peut varier ».
- Pourquoi : on n'a pas les données d'étape du dépannage.
- Mise en œuvre : propriété « Étape détaillée » (off par défaut) sur Bloc En cours 36:92 ; gardée « on » pour le statut sinistre (D01, « Étape 2 sur 3 »).
- À trancher : les stylescapes Clarté et Repère montrent encore le stepper « Reçue / En route / Sur place / Terminé ».

## 02/12 · Pas de notion de « proche »
- Décision (lead) : la notion de « proche » n'existe pas chez AFA. On parle de « bénéficiaire » (« un autre bénéficiaire » à côté de « Moi »).
- Le mot-clé de marque « Proche » devient « Humain » (stylescapes, deck).
- Appliqué : deck, brief, flows, wireframes (specs), script de démo, étude des références, Figma. Les revues et analyses datées gardent leur texte d'origine (archives). L'entrée du 01/12 ci-dessus (« Proche ») est remplacée par celle-ci.

## 02/12 · Exploration UI avant la stratégie UI
- Décision (lead) : avant la note de stratégie UI, explorer les écrans clés en plusieurs pistes (accueil, SOS, suivi d'une demande).
- Outil : Figma pour l'exploration ; le lead connectera Sketch ensuite (outil de l'UI à confirmer).
- Direction visuelle (gate 2) : pas encore communiquée. L'exploration est montrée dans les deux styles ; ce n'est pas de la haute fidélité validée.

## 02/12 · Sketch abandonné, on reste sur Figma
- Décision (lead) : on oublie Sketch. L'exploration et l'UI se font dans Figma, où sont déjà les wireframes, les variables et le prototype.

## 02/12 · Exploration UI : on commence par le verre (style Apple)
- Décision (lead) : l'exploration démarre par l'effet verre façon Apple (dans l'esprit de Clarté). Première étape : une bibliothèque de composants en verre, à vérifier par le lead avant les écrans.
- Ce n'est pas encore le choix formel de direction (gate 2).

## 08/12 · Direction artistique : le lead dessine les composants de référence
- Décision (lead) : la direction artistique demande plus de réflexion. Le lead dessine lui-même quelques composants de référence dans Figma ; le studio décline ensuite le reste à partir de ses composants.
- Lot 1 verre (page 41, section 207:2) gardé comme exploration, pas comme référence. Lots 2 et 3 en pause.

## 08/12 · Icônes 3D : style validé
- **Décision :** le lead valide le style des icônes 3D (matière pâte à modeler, vue 3/4, lumière en haut à gauche, palette AFA bleus + blanc + gris, aucun rouge).
- **Qui :** le lead.
- **Pourquoi :** test de 3 icônes (dépannage, voyage, santé) cohérent et sans confusion avec le rouge du SOS.
- **Règles :** icônes décoratives seulement, jamais dans la barre d'onglets. Fond transparent, 2048 px, sujet à 84 % du cadre.
- **Où :** Figma, page « 44 · Icônes 3D (08/12) » ; fichiers dans `ui/icones-3d/`.

## 08/12 · Icônes 3D : la dépanneuse est la référence de couleur
- **Décision :** toutes les icônes suivent les bleus de la dépanneuse (bleu vif #0062B8, bleu clair #5FB2E6, blanc ; marine seulement en petits détails). La valise et la trousse ont été refaites.
- **Qui :** le lead.
- **Pourquoi :** la valise et la trousse étaient dans un bleu marine terne, pas de la même famille.
- **Comment :** chaque icône est recalée automatiquement sur les couleurs de la dépanneuse (`ui/icones-3d/pipeline.py`).

## 08/12 · Carte contrat : pas d'illustration, finition holographique
- **Décision :** la carte contrat ne porte aucune illustration (ni icône 3D). Elle garde les mêmes informations (produit, validité, début, bénéficiaires, n° de contrat avec copie, logo AFA), lues dans cet ordre, avec une finition feuille holographique.
- **Qui :** le lead.
- **Pourquoi :** l'icône 3D et l'accumulation d'éléments rendaient la carte illisible et peu crédible ; l'objectif est une structure lisible et accessible, avec un effet « signature ».
- **Où :** Figma page 41, composant « Carte contrat · Holographique · v2 » (313:1196), présentation 318:1196.
- **Règle :** les bandes lumineuses restent hors de la colonne de texte ; contraste mesuré ≥ 6,4:1 au pire point.

## 08/12 · Couleur de marque : bleu AFA = #0275C9
- **Décision :** le bleu Africa First Assist officiel est **#0275C9**. Il remplace #006FB1 partout (tokens, composants, prompts).
- **Qui :** le lead.
- **Contraste :** #0275C9 sur blanc = 4,8:1 (AA pour le texte) ; blanc sur #0275C9 = 4,8:1.

## 08/12 · « Back to the roots » : Lemonade est la référence UI
Source : page Notion « Back to the roots » (lead). Réponses du lead le 08/12 :
- **Carte contrat :** style Lemonade (carte blanche, point de statut, n° de contrat) partout ; la carte holographique sert de vedette en haut du détail d'un contrat.
- **Barre de navigation :** pilule flottante façon Lemonade ; Accueil, Contrats, SOS (centre, rouge #981222, très contrasté), Sinistres, Aide ; Material Symbols ; **icône + libellé** (lisibilité, Hassan).
- **En-tête de l'accueil :** profil, aide (?), bouton Nouveautés.
- **Accueil :** toaster d'alerte, carte(s) contrat, « Plus d'actions » (Ajouter un contrat, Historique des sinistres, Déclarer un sinistre), section Nouveautés AFA.
- **Ajouter un contrat :** rattacher un contrat existant (saisie du n°), pas de vente.
- **Détail d'un contrat :** onglets Aperçu · Garanties · Bénéficiaires · Documents.
- **Alertes :** toaster type Lemonade (carte blanche en haut, icône, fermer).

## 09/12 · Police de l'app : Inter
- **Décision :** Inter est la police AFA. Elle remplace DM Sans et Merriweather (titres à empattements) partout.
- **Qui :** le lead.
- **Mise en œuvre :** page 50 (styles « L · … » et textes) et carte holographique 313:1196 passées en Inter ; anciens titres serif → Inter Semi Bold, interlettrage −1,5 %. Reste à corriger : titre « Accueil » disparu de l'en-tête, ligne « Valable jusqu'au … · 3 bénéficiaires » mal coupée.

## 09/12 · Prototype codé iOS (SwiftUI, Xcode)
- **Décision :** le lead veut développer l'app dans Xcode, avec un agent dans une autre session.
- **Livrable :** prompt complet `ui/2026-12-09-prompt-app-ios.md`.

## 10/12 · Direction de l'accueil choisie
- **Décision :** le lead choisit son accueil « A · Accueil · haut de page-chosen » (Figma « AFA app design », tgdTiQ87ORt9qE1ADcS5l9, nœud 1:466) et veut continuer sur cette version.
- **Ce qu'elle fixe :** en-tête « Bonjour, prénom » + pilule Nouveautés (diamant) ; carte contrat bleue holographique en tête de l'accueil (plus seulement dans le détail) ; « Mes actions » (Déclarer un dossier, Historique des sinistres, Ajouter un contrat) ; Nouveautés en carrousel ; SOS bouton verre surélevé, cœur rouge en dégradé.
- **Qui :** le lead.
- **Prompt iOS mis à jour** pour en faire la référence principale.

## 10/12 · Accueil : recommandations du studio acceptées
- **Décision (lead, « on reste sur la dernière proposition ») :** titre « Mes contrats » au-dessus de la carte ; « Déclarer un sinistre » (pas « dossier ») ; accès au profil à gauche de « Bonjour, prénom » ; textes de la carte à 14 px minimum ; statut du contrat en toutes lettres sur la carte.
- **Suite :** adapter les wireframes à l'accueil choisi → revue du lead → version validée → on continue.

## 10/12 · Wireframes v2 : où et comment
- **Décision (lead) :** les wireframes v2 restent dans l'ancien fichier « AFA · Wireframes » (zu5soLrhCl2QgFV1IIRdXM), nouvelle page « 60 · Wireframes v2 ». Revue du lead par commentaires Figma. Travail par lots (1 Accueil + Contrats, 2 SOS, 3 Déclarer, 4 Sinistres et suivi), critic avant chaque envoi.

## 10/12 · Direction visuelle A « L'objet précieux » (gate 2)
- **Décision :** le lead choisit la direction A du benchmark Mobbin (`research/2026-12-10-benchmark-mobbin.md`).
- **Principe :** sombre et immersif seulement sur 3 moments forts (carte / détail contrat, ETA, SOS) ; le reste clair, façon Lemonade.
- **Pourquoi :** effet « waouh » pour les parties prenantes sans charger les écrans de tâche (règle peak-end). Prolonge 1:466.
- **Qui :** le lead.

## 10/12 · Design system AFA : techno et méthode
- **Décision (lead) :** l'app sera développée en **React Native**. Le design system est construit dans le fichier Figma 0nyPJyWqsfgiuOHb2BlRfT (à renommer « AFA · Design System »), puis publié en bibliothèque par le lead.
- **Principes :** tokens sémantiques façon shadcn (portables vers NativeWind / React Native), fondations iOS (cibles 44 pt), deux modes « Clair » et « Objet précieux » (direction A), prêt pour l'arabe (RTL), WCAG 2.2 AA.
- **Méthode (lead, « on commence ») :** par étapes. D'abord les fondations (variables + styles de texte), revue du lead par commentaires Figma, puis les composants.

## 10/12 · Barre d'onglets en verre, thèmes par type de contrat
- **Décision (lead) :** la barre d'onglets flottante passe en verre (Verre/Barre d'onglets), comme proposé dans les fondations (section 24:3). Elle remplace la pilule blanche opaque de 1:466.
- **Demande (lead) :** chaque type de contrat (Voyage, Auto, Santé) a son propre thème de carte, avec un motif lié. Explorations à produire, puis choix du lead.

## 10/12 · Thème des cartes contrat : option 1 « Motif seul »
- **Décision (lead) :** option 1 de la page « Explorations · Thèmes contrat » (Figma 0nyPJyWqsfgiuOHb2BlRfT, section 32:8). Même dégradé bleu AFA sur toutes les cartes ; seul le motif guilloché change selon le type (Voyage : globe et arcs de vol ; Auto : arcs de compteur ; Santé : vagues douces). Pastille icône + mot pour le type.
- **Écartées :** option 2 (teinte par type), option 4 (carte en verre teinté), option 5 (verre Apple sur fond sombre en haut de l'accueil). L'accueil reste clair, comme dans 1:466. Le verre reste réservé à la barre d'onglets, au SOS et au panneau de la carte.
- **Qui :** le lead.
