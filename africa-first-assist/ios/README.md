# AFA · Prototype iOS (SwiftUI)

Prototype haute fidélité et navigable de l'application AFA. Données fictives, aucun backend, aucune dépendance externe. Il suit le prompt `studio/ui/2026-12-09-prompt-app-ios.md`.

> **État :** le code a été écrit dans un environnement cloud sans Mac. Tous les fichiers Swift passent l'analyse syntaxique (Swift 6.0.3 Linux) et la logique métier (Foundation seule) passe 37 vérifications. **SwiftUI n'a pas encore été compilé** : la première compilation dans Xcode peut demander quelques petites corrections. Les captures simulateur et la comparaison avec Figma restent à faire sur Mac (voir la liste en bas).

## Lancer

1. Xcode 16 ou plus récent (le projet utilise les dossiers synchronisés d'Xcode 16).
2. Ouvrir `ios/AFA.xcodeproj`.
3. Choisir le schéma **AFA** et un simulateur iPhone 15 ou 16 (iOS 17+).
4. ⌘R.

Bundle ID : `ma.africafirstassist.prototype`. Aucune signature particulière n'est nécessaire pour le simulateur.

## Organisation

```
AFA/
  App/            AFAApp, RootView, AppModel (état global, routes, scénarios)
  DesignSystem/
    Tokens/       couleurs, typo Inter, espacements, icônes, formats
    Components/   boutons, tab bar, cartes, chat, états, toasts… (chacun avec #Preview)
  Features/       Home, SOS, Contracts, Claims, Declare, Help, Profile, News, Demo
  Services/       protocoles + implémentations mock
  Mock/           DemoData, DemoScenario, DemoClock
  Models/         Contract, Claim, ClaimDraft
  Resources/Fonts Inter (4 graisses) + Material Symbols Rounded
  Assets.xcassets couleurs clair/sombre, illustrations 3D
  Localizable.xcstrings  fr (source) + ar
Scripts/          générateurs (icônes, assets, chaînes) + tests de logique
Licenses/         licences des polices
```

## Scénarios de démo

Menu caché : **appui long sur le titre « Accueil »** (ou l'action VoiceOver « Menu de démo »). L'heure de démo est fixée au 9 décembre 2026, 22 h 47 (Casablanca).

| Scénario | Ce qu'il montre |
|---|---|
| Youssef · SOS | Panne de nuit : SOS → appel `tel:` → après l'appel, ETA « Arrivée estimée vers 23:15 · Délai moyen, peut varier », rappel, chat, partage de position |
| Imane · Déclare | Déclaration en chat : événement, date, bénéficiaire, suggestions `auto_awesome`, récapitulatif, « Confirmer et envoyer » |
| Fatima · Suit | Dossier de Salma en cours (étape 2/3), document demandé, message de la conseillère |
| Hassan · Contrats | Contrats actif, bientôt échu (22 jours), expiré ; renouvellement ; ajout d'un contrat. **Bascule l'app en arabe** |
| Erreurs | Chargements en échec, réessai, 3 échecs d'envoi |
| Hors ligne | Bandeau hors ligne, brouillon conservé, SOS toujours disponible |
| Sans contrat | États vides et ajout d'un contrat |

Le menu permet aussi de changer la langue, le thème et la latence simulée.

## Règles absolues : où elles sont appliquées

| Règle | Où |
|---|---|
| Rouge #981222 réservé au SOS | `AFAColor.sos` utilisé seulement dans `AFAButtons` (style SOS), `AFATabBar` (bouton SOS), `SOSSheet` et `SOSFlow` |
| « bénéficiaire », jamais « proche » | Toutes les chaînes ; vérifié par recherche dans `Localizable.xcstrings` |
| SOS = appel `tel:`, aucune donnée envoyée | `SOSFlow` ouvre `tel:` ; la position n'est partagée qu'à la demande (`LocationShareView`) |
| Dépannage : ETA seule | `AssistanceDetailView`, `AfterCallView` (pas d'étapes) |
| Suggestions marquées `auto_awesome` | `SparkleMark` dans `ActionRow` et les réponses rapides du chat, plus l'en-tête des suggestions de `DeclarationView` |
| Ne jamais redemander ce qu'AFA sait | Déclaration pré-remplie depuis le profil et les contrats |
| Classement par événement | `ClaimEvent` (10 événements) ; le contrat est déduit, pas demandé |
| Décès : ton calme, pas de minuteur, appel/rappel visibles | Branche décès de `DeclarationModel` + `DeclarationView` |
| Rien n'est envoyé avant « Confirmer et envoyer » | `DeclarationModel.submit()` n'est appelé que par ce bouton |
| Pas de texte de remplissage | Contenu inventé préfixé « [Exemple] » |

## Couleurs et contraste (WCAG 2.2 AA)

Les couleurs sont dans `Assets.xcassets` (générées par `Scripts/generate_assets.py`), avec une variante sombre pour chacune. Tous les couples texte/fond ont été vérifiés à 4,5:1 minimum (3:1 pour les grands textes et les icônes). Exemple : texte secondaire sombre #A7B2BE sur #18222D = 7,47:1. Accent : #0275C9 en clair, #4DB3E6 en sombre.

## Polices et icônes

- **Inter** (Regular, Medium, SemiBold, Bold), seule police de l'interface. Licence OFL : `Licenses/Inter-LICENSE.txt`.
- **Material Symbols Rounded** (Apache 2.0), dessinées par code Unicode. `Scripts/generate_icons.py` régénère `AFAIcon.swift`. `location_on`, `draft`, `error_outline` et `location_pin` n'existent pas dans la police : `pin_drop` et des équivalents sont utilisés.
- Les tailles suivent Dynamic Type (`relativeTo:`).

## Langues et RTL

- `Localizable.xcstrings` : 436 clés, français (source) et arabe. `python3 Scripts/extract_strings.py AFA Scripts/translations-ar.json AFA/Localizable.xcstrings` la régénère à partir du code et de `Scripts/translations-ar.json`.
- La langue change dans l'app (menu de démo ou Profil) via `locale` et `layoutDirection`. Les icônes directionnelles sont retournées en RTL. Les chiffres restent latins (`ar_MA`).
- **L'arabe est un premier jet à faire relire par une personne arabophone.**

## Accessibilité

Libellés et regroupements VoiceOver, cibles de 44 pt minimum, Dynamic Type, Reduce Motion respecté (inclinaison de la carte holographique désactivée), contraste AA en clair et en sombre, aucune information portée par la couleur seule (badges avec texte et icône).

## Écarts avec les maquettes

- **Logo :** fichier non fourni, remplacé par un espace réservé (`AFALogoPlaceholder`).
- **Captures Lemonade :** absentes du dépôt ; le style est interprété depuis le prompt.
- **Figma, frame 340:2786 « Accueil · haut de page-chosen » :** elle montre « Bonjour, Sanaa », la carte holographique sur l'accueil, une liste « Mes actions » avec des lignes de 32 pt et « Déclarer un dossier ». Le prompt a été suivi à la place (persona et libellés du prompt, lignes de 44 pt pour l'accessibilité). À arbitrer.
- **Carte contrat :** validité et bénéficiaires sur deux lignes pour tenir en arabe et en grande taille de texte.
- **Toast de renouvellement :** affiche les jours réellement restants (22) au lieu d'une valeur fixe de 30.
- **Autorisation de localisation :** la boîte de dialogue système est simulée.
- **`tel:`** ne fonctionne pas dans le simulateur ; un bouton « démo seulement » simule la fin d'appel.
- **Règle de couverture par territoire :** règle de démo [Exemple].
- **Documents :** PhotosPicker et import PDF ; pas d'option appareil photo.
- **Arabe :** Inter n'a pas de glyphes arabes, le système prend la police arabe par défaut.
- **Préférences de notification :** locales seulement.
- **Pluriels arabes :** pas encore gérés (formes duel et pluriel).

## Données [Exemple]

Personnes, numéros, contrats (AUTO-2026-0481, VOY-2026-1127, VOY-2025-0874, SAN-2026-0093), dossiers (SIN-2026-12-0129, SIN-2026-07-0052, SIN-2026-04-0017), actualités et FAQ sont fictifs (`Mock/DemoData.swift`).

## À faire sur Mac

- [ ] Compiler et corriger les éventuelles erreurs SwiftUI.
- [ ] Captures de chaque écran, comparées avec la page Figma 50.
- [ ] Parcours complet en arabe (RTL).
- [ ] Grande taille de texte (AX3).
- [ ] Mode sombre.
- [ ] VoiceOver sur les parcours SOS et déclaration.
- [ ] Ajouter l'icône d'app.

## Questions ouvertes

1. Quelle version de l'accueil retenir : celle du prompt ou la frame Figma 340:2786 ?
2. Fichier du logo AFA et icône d'app ?
3. Qui relit l'arabe ?
4. Règle réelle de couverture par territoire et par produit ?
5. Faut-il l'option appareil photo pour les documents ?

## Vérifier la logique sans Xcode

```
Scripts/run-logic-tests.sh
```
