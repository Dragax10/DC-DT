# Prompts pour agents Figma · composants de l'app AFA (08/12)

Mode d'emploi : coller le **bloc Contexte** au début de chaque prompt, puis le prompt du composant. Prompts en anglais (meilleurs résultats), textes d'interface en français. Relire chaque résultat avant de l'adopter : contraste, cibles, rouge réservé au SOS.

## Contexte (à coller en tête de chaque prompt)

```
Context: mobile app (iOS + Android, 390×844) for beneficiaries of AFA, a Moroccan assistance company (car breakdown, travel, health), used in Morocco and abroad. Users: Imane (24, tech-savvy), Youssef (38, stressed driver at night), Hassan (62, larger text, low tech confidence). Many moments are stressful: the UI must be calm, obvious, readable at a glance.
Brand: AFA blue #006FB1 (primary), navy #1F4E80, night #0B2A45, sky #EAF3FA, light blue #4DB3E6. Red #981222 is reserved for SOS only — never use red anywhere else. Font: Inter / Inter Display.
Rules: WCAG 2.2 AA (4.5:1 text, 3:1 icons and UI), touch targets ≥ 48 px (56 px for critical actions), no thin weights below 17 px, state never shown by colour alone. Light and dark themes. Must mirror cleanly for Arabic (RTL). UI copy in French, short and plain. Never use the word "proche": covered people are "bénéficiaires". We do not have step-by-step repair status: only an estimated arrival time.
Deliver: a Figma component set with variants and auto layout, light + dark, plus 2–3 distinct visual explorations of the component.
```

## 1. Barre d'onglets
```
Design a bottom tab bar with 5 items: Accueil, Contrats, SOS (centre), Sinistres, Aide. SOS is a raised solid red circular button, always visible, larger than the other items. Each tab has an icon + label (label ≥ 13 px). Variants: active tab = Accueil / Contrats / Sinistres / Aide (active state shown by fill/shape AND weight, not colour only). Include safe-area spacing. Explore 3 styles: classic docked bar, floating capsule, minimal with an indicator.
```

## 2. Bouton SOS
```
Design the SOS button: solid red #981222, white "SOS" label, circular, 64–72 px, the most recognisable element of the app. States: default, pressed, focused, disabled-offline (still tappable to call). Add a subtle separation ring so it stays visible on light, dark and photo/map backgrounds. Explore 3 treatments (flat, ring, soft glow) without adding any other red element.
```

## 3. Feuille SOS (choix d'aide)
```
Design a bottom sheet opened by the SOS button, reachable in 2 taps. Title "Besoin d'aide ?". Three large choices, each with icon, label and one helper line: "Appeler" (primary, "Un conseiller répond 24/24"), "Être rappelé" ("On vous rappelle sous 10 min"), "Chat" ("Écrire à un conseiller"). Close button "Fermer". Rows ≥ 64 px tall. Variants: default; offline (only "Appeler" active, others disabled with a short reason "Pas de connexion"). Explore 3 layouts: stacked list, large tiles, one hero call button + two secondary.
```

## 4. Boutons
```
Design a button system: primary (solid AFA blue), secondary (outline or tonal), tertiary (text), destructive is NOT needed. Sizes L 56 px and M 48 px, full-width and hug variants, optional leading icon. States: default, pressed, focused, disabled, loading. Labels like "Appeler l'assistance", "Suivre", "Plus tard". Explore 3 shape languages: pill, rounded 16, rounded 12.
```

## 5. Carte « En cours » (demande d'assistance)
```
Design the home-screen card for an active assistance request. Content: status chip "En cours" + "Dépannage" + "Assistance Auto"; clock icon + "Arrivée estimée vers 23:15" with helper "Délai moyen, peut varier"; an optional suggestion line marked with a small sparkle icon (no text tag): "22:58 · Un dépanneur a accepté votre demande."; primary button "Suivre". Do NOT show steps, progress bars or "Étape x sur y". Variants: with suggestion / without; long text. Explore 3 hierarchies: ETA as hero number, compact card, card with a calm illustration area.
```

## 6. Carte contrat
```
Design a contract card. Content: type chip with icon (Auto / Voyage / Santé), title "Assistance Auto", "Contrat n° AUTO-2026-0481", "Valable du 01/03/2026 au 28/02/2027", chevron to details, and pagination "Contrat 1 sur 2" for a horizontal carousel. Variants: active, expiring soon ("Expire dans 12 jours", not red), expired (still readable, clear label). Explore 3 styles: card with type colour band, minimal list row, wallet-pass look.
```

## 7. Carte dossier sinistre
```
Design a claim-file card for the "Sinistres" tab. Content: "Frais médicaux · Salma Bennani", reference "SIN-2026-12-0129", status label (Reçu / En étude / Pièce demandée / Remboursé / Refusé) with a short next-step line (e.g. "Ajoutez la facture de l'hôpital"), date of last update, chevron. Status must be clear without colour (icon + word). Variant "Pièce demandée" includes a secondary button "Ajouter le document". Explore 3 densities.
```

## 8. Chat de déclaration (bulles + saisie)
```
Design chat components for a guided claim declaration: agent/assistant bubble, user bubble, timestamp, typing indicator, quick-reply chips (e.g. "Moi-même", "Un autre bénéficiaire"), attachment preview (photo/PDF), a summary card "Récapitulatif" with "Modifier" per line, and the input bar (text field, attach, send; send ≥ 48 px). Include a progress label "Question 3 sur 6". Variants: sending, sent, failed ("Non envoyé · Réessayer"). Explore 3 styles: classic bubbles, card-based conversation, minimal.
```

## 9. Notification et bannière
```
Design an in-app banner and a push-notification preview. Content: app icon, "AFA Assistance · maintenant", title "Le dépanneur arrive vers 23:15", body "Votre demande AS-24817 est prise en charge." Variants: info, success, needs action ("Pièce demandée"), offline ("Hors ligne · dernière mise à jour 22:41"). No red except an SOS-related alert. Explore 3 styles.
```

## 10. Barre du haut
```
Design a top navigation bar: back button (48 px), centred or left title (e.g. "Mes contrats", "Dossier SIN-2026-12-0129"), optional trailing action (call icon). Variants: large title (scroll top), compact (scrolled), with search. Must mirror for RTL. Explore 3 styles.
```

## 11. Champs de formulaire
```
Design form fields: text input with label above, helper text, error text (icon + message, not colour only), phone field with country code (+212 default, others for abroad), date picker field, dropdown/select, and a search field. States: empty, focused, filled, error, disabled, prefilled-from-contract (shows "Prérempli" with a small lock or info icon). Explore 3 styles: outlined, filled, underlined.
```

## 12. États système
```
Design system state components: offline banner ("Pas de connexion · Appeler reste possible"), error panel with "Réessayer" and "Appeler", empty state (e.g. "Aucun dossier en cours"), loading skeletons for a card and a list, and an "expired link" panel. Tone: calm, always one clear way out (never a dead end). Explore 3 illustration approaches: none/icon only, soft spot illustration, line illustration.
```

## 13. Fiche conseil (onglet Aide)
```
Design a short advice card and its detail layout for the Help tab: e.g. "Panne sur autoroute : 3 gestes" — numbered steps (1. Mettez-vous en sécurité derrière la glissière, 2. Gilet et triangle, 3. Touchez SOS), each with an icon; ends with a link to SOS. Card variants: before-travel tip, under-stress guide, useful news. No advertising look. Explore 3 styles.
```
