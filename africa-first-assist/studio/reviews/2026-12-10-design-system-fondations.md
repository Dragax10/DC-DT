# Revue critique · Design system AFA, Fondations v0.1

10 décembre 2026 · Critic · Fichier Figma `0nyPJyWqsfgiuOHb2BlRfT`, page Fondations 3:2, couverture 8:2.
Spec : `ui/2026-12-10-design-system-fondations.md`. Lu : brief, standards, 4 dernières décisions, prompt iOS sections 1 et 2.
Méthode : captures des 8 sections et de la couverture ; lecture seule par API des variables (scopes, syntaxe de code, alias, modes), des styles et des 565 textes de la page ; contrastes recalculés indépendamment (formule WCAG 2.x) ; simulation daltonisme (matrices de Machado 2009, écart CIE76 ΔE). Rien n'a été modifié.

## VERDICT : Prêt avec corrections

Les fondations sont saines : alias complets, deux modes remplis, tous les textes en Inter et ≥ 14, toutes les couleurs des cadres liées à des variables, contrastes de la spec justes. Trois points doivent être réglés **avant de construire les composants**, parce qu'ils se propagent dans tout ce qui suivra : le scope texte de `status-active` (échec AA), l'anneau de focus identique au bouton principal, et la couleur d'erreur indiscernable de l'avertissement pour les daltoniens.

### Vérification des règles absolues

| Règle | Résultat |
|---|---|
| Rouge #981222 réservé au SOS | OK. Seuls `sos`, `sos-core-*` et les primitives `sos/*` l'utilisent. `destructive` est en orange. Pas de jeton badge ou alerte en rouge. |
| « bénéficiaire », jamais « proche » | OK. « proche » n'apparaît qu'une fois, dans l'énoncé de la règle (7:346). |
| Aucun texte sous 14 | OK. 565 textes, tailles 14 à 36, tous liés à un style de texte. |
| Inter seule | OK. Inter Regular, Medium, Semi Bold, Bold uniquement. |
| Étincelle = suggestion | OK dans la règle (7:340) et la note iconographie. Pas de spécimen visuel de l'icône (mineur, voir 15). |

### Contrastes recalculés (échantillon)

Tous les ratios de la spec sont confirmés à 0,01 près. Paires supplémentaires, absentes de la spec :

| Paire | Clair | Objet précieux | Seuil | Verdict |
|---|---|---|---|---|
| ring sur primary (bouton focalisé, sans décalage) | **1,00** | **2,03** | 3 | Échec dans les deux modes |
| status-active **comme texte** sur card | **3,41** | 5,93 | 4,5 | Échec en Clair |
| sos sur card (SOS dans la barre d'onglets) | 7,94 | **1,53** | 3 | Compensé par sos-ring (blanc 13,17:1 sur card) ; à documenter |
| ring sur sos (SOS focalisé, sans décalage) | **1,80** | 3,64 | 3 | Échec en Clair |
| destructive-muted sur card (encart d'erreur) | 1,03 | 1,36 | (surface) | Encart d'erreur invisible en Objet précieux |
| warning (pastille) sur card | 1,10 | 9,25 | (surface) | OK, porté par le texte |
| link sur muted | 4,5+ | 7,58 | 4,5 | OK |
| input sur background | 3,52 | 4,62 | 3 | OK |
| status-expired sur background | 4,33 | 4,15 | 3 | OK |

### Erreur #C2410C contre avertissement ambre : recommandation

Écart de couleur entre le texte d'erreur #C2410C et le texte d'avertissement #8A5A00 (ΔE, plus c'est haut plus c'est distinct ; sous ~10 = quasi identique) :

| Vision | Orange #C2410C / ambre #8A5A00 | Rose #BE185D / ambre #8A5A00 | Orange / SOS #981222 | Rose / SOS #981222 |
|---|---|---|---|---|
| Normale | 36,5 | 68,4 | 28,7 | 28,4 |
| Protanopie | **6,7** | 63,9 | 33,5 | 28,1 |
| Deutéranopie | **9,0** | 37,4 | 26,4 | 23,6 |
| Tritanopie | 43,1 | 46,0 | 13,8 | 14,3 |

Les deux couleurs ont presque la même luminance (1,14:1 entre elles). Pour environ 8 % des hommes (protan et deutan), l'orange et l'ambre deviennent le même olive (#877800 contre #766905 en deutéranopie). Les fonds d'alerte (orange/50 contre amber/50) sont aussi très proches (ΔE ≈ 10).

L'argument de la spec contre le rose (« plus proche du rouge à l'œil ») ne tient pas dans les mesures : le rose et l'orange sont à la même distance du rouge SOS en vision normale (28,4 contre 28,7) et en deutéranopie (23,6 contre 26,4).

**Recommandation :** adopter le rose foncé #BE185D pour `destructive` en Clair (6,04:1 sur blanc, 5,58 sur background, 5,53 sur un fond rose/50 #FDF2F8) et #F472B6 en Objet précieux (5,95 sur deep/900, 4,97 sur deep/800, 6,75 sur deep/950 ; #1E2A36 dessus = 5,51). Dans tous les cas, imposer des icônes de forme différente : erreur = `error` (cercle), avertissement = `warning` (triangle). Si le lead garde l'orange, la forme de l'icône devient la seule différence pour les daltoniens et doit être une règle écrite. Décision du lead attendue (question ouverte 1 et 4 de la spec).

## Constats

| # | Gravité | Où | Problème | Principe | Correction |
|---|---|---|---|---|---|
| 1 | **Bloquant** (avant composants) | Variable `status-active` (collection Sémantique) ; spec ligne 68 « fond, texte » | Le scope autorise TEXT_FILL. En Clair, #1E9E6A en texte sur card = 3,41:1, sur background = 3,16:1 : échec AA texte. La spec dit elle-même « jamais comme texte » (ligne 153) mais la variable et le tableau l'autorisent. | WCAG 1.4.3 ; cohérence | Retirer TEXT_FILL du scope. Le libellé « Actif » utilise `foreground` ou `muted-foreground`. Si un texte vert est voulu, créer `success-foreground` = green 700 (≥ 4,5:1, par ex. #157A52 = 5,33:1 sur blanc). Corriger la ligne 68 de la spec. |
| 2 | **Bloquant** (avant composants) | Variable `ring` ; règle 7 (7:340) « anneau ring, 2 px » | En Clair, `ring` = `primary` = #0275C9 : un bouton principal focalisé a un anneau à 1,00:1 sur lui-même (2,03:1 en Objet précieux). Sur le SOS, 1,80:1 en Clair. Sans décalage, le focus est invisible sur les deux actions les plus importantes. | WCAG 2.4.7, 1.4.11 ; Nielsen #1 visibilité de l'état | Définir le focus comme anneau 2 px **décalé de 2 px** par une bande `ring-offset` (= `background`, ou `card` selon la surface). Ajouter les variables `ring-offset` (couleur) et `ring-width` / `ring-offset-width` (nombres). Avec le décalage : 4,42:1 en Clair, 6,69:1 en Objet précieux. Ajouter les paires ring/primary et ring/sos au tableau des contrastes. |
| 3 | **Bloquant** (décision lead) | `destructive` (orange/700, orange/400) contre `warning-foreground` (amber/700) ; spec, questions 1 et 4 | Indiscernables pour les protans et deutans (ΔE 6,7 et 9,0 ; voir tableau). Les erreurs et les avertissements cohabiteront dans la déclaration et le suivi. | WCAG 1.4.1 ; Nielsen #9 aider à reconnaître les erreurs | Voir la recommandation ci-dessus : rose #BE185D / #F472B6, et forme d'icône obligatoire et différente. À trancher par le lead avant le composant Alerte. |
| 4 | Important | Collection Sémantique (36 variables) | Il manque des jetons dont les composants annoncés auront besoin : voile de fond de feuille (`overlay` / scrim, feuille SOS), état désactivé (`disabled`, `disabled-foreground` ou règle d'opacité), états pressés (`primary-pressed`, `secondary-pressed`, `sos-pressed`), barre d'onglets en verre (`tab-bar` translucide + flou), bulles de chat (`bubble-user`, `bubble-user-foreground`, `bubble-agent`, `bubble-agent-foreground`), bandeau hors ligne (`offline` / `offline-foreground`), succès (`success`, `success-foreground`, confirmation « Dossier envoyé »), squelette de chargement (`skeleton`), `ring-offset`. Côté dimensions : épaisseurs de trait (1, 2), taille d'icône 24, diamètre du SOS 64, hauteur de barre d'onglets. | Complétude ; standards §4 (états vide, chargement, erreur, succès) | Ajouter ces jetons maintenant, en alias des primitives, dans les deux modes, et vérifier leurs contrastes. Signaler ceux qui sont nouveaux (règle « design system d'abord »). |
| 5 | Important | Syntaxe de code WEB `var(--nom)` ; note Code (7:340) ; `holo-panel` à 40 %, `holo-shadow` à 34 % | Pour NativeWind, une variable CSS en hex ne permet pas les modificateurs d'opacité (`bg-holo-panel/40`) : Tailwind attend des canaux (`rgb(var(--holo-panel) / <alpha-value>)`). Par ailleurs, Objet précieux ne s'applique qu'à 3 zones : il faut un mécanisme de mode **par sous-arbre** (`vars()` de NativeWind sur un conteneur), pas un thème global. Rien ne le dit. Les syntaxes iOS et Android sont vides (acceptable en React Native, mais à dire). | Cohérence ; portabilité vers le code | Documenter le format d'export (canaux RVB ou jetons alpha dédiés : `holo-panel-40`), et la règle de portée : « le mode Objet précieux s'applique à un conteneur ». Ajouter une ligne dans la note Code (7:340) et dans la spec. |
| 6 | Important | Toutes les sections (5:2 à 7:340) | Rayons et espacements des cadres de documentation codés en dur : 198 rayons sur 208 et 341 espacements sur 341 ne sont liés à aucune variable (ex. 5:2 rayon 24 et gap 32, 5:16 rayon 20, 5:19 rayon 12), alors que `radius/*` et `spacing/*` existent. Les couleurs et traits, eux, sont tous liés. | Cohérence ; design system d'abord | Lier `cornerRadius`, `itemSpacing` et les marges internes aux variables `radius/*` et `spacing/*`. Sinon, la page ne prouve pas que l'échelle suffit. |
| 7 | Important | Élévation : 7:333 (et 7:327) | L'ombre de la carte holographique est coupée : le cadre parent 7:333 a `clipsContent` activé et la même largeur que la carte (335). On voit des bords gris verticaux sur la capture. La section énonce la règle inverse (« jamais coupées par un conteneur »). | Cohérence ; crédibilité de la doc | Désactiver le rognage sur 7:327 et 7:333, ou leur donner une marge ≥ 24 autour de la carte. |
| 8 | Important | Contrastes 5:418, lignes « Interface 3:1 » ; ligne Interdit 5:746 | (a) Les 6 échantillons non textuels portent tous le libellé « Actif », y compris `status-expired`, `input`, `ring` et `sos` : la doc montre un point gris étiqueté « Actif », ce qui contredit la règle 5. (b) La paire sos/background est montrée sur fond card en Objet précieux, mais le ratio est calculé sur background. (c) Une seule des 4 interdictions de la spec est affichée. (d) Paires manquantes : ring/primary, ring/sos, sos/card en Objet précieux (1,53, cas de la barre d'onglets). | Nielsen #4 cohérence ; exactitude | Libellés réels par ligne (« Expiré », « Champ », « Focus », « SOS »). Aligner fond de l'échantillon et fond du calcul. Afficher les 4 interdictions. Ajouter les paires listées. |
| 9 | Important | `destructive-muted` en Objet précieux = deep/950, identique à `muted` | En Objet précieux, un encart d'erreur a la même couleur qu'une surface discrète (1,36:1 contre card) : rien ne le distingue hors l'icône et le texte. | Nielsen #9 ; WCAG 1.4.1 | Créer une primitive teintée sombre (ex. rose ou orange très foncé) pour `destructive-muted` en Objet précieux, ou imposer un contour `destructive` sur l'encart. Vérifier destructive dessus ≥ 4,5:1. |
| 10 | Important | Typographie 7:172 ; spec « Styles de texte » | Dynamic Type est affirmé mais non spécifié pour React Native : `fontScale` y est un multiplicateur linéaire (pas les courbes iOS par style), aucune limite n'est fixée. Aux tailles d'accessibilité, Display 36 passerait à ~90, et les libellés de la pilule d'onglets (Onglet 14) déborderaient. | WCAG 1.4.4 ; Apple HIG Dynamic Type | Écrire la règle : `maxFontSizeMultiplier` par style (ex. Display et Onglet plafonnés à 1,3 ; corps libre jusqu'à 2), conteneurs à hauteur libre, et pour la barre d'onglets la vue « Large Content Viewer » au lieu d'agrandir le libellé. Vérifier que les interlignes suivent l'échelle. Donner la correspondance avec les styles iOS (Titre écran = Title 1 28/34, Titre carte = Title 2 22/28, Ligne d'action = Body 17/22). |
| 11 | Important | Display, spécimen 7:172 ; spec question 3 | Le spécimen applique Display 36 à toute la phrase « Arrivée estimée vers 23:15 ». Sur un écran de 390 pt (350 utiles), elle ne tient pas sur une ligne, et la règle 4 du prompt prévoit la phrase complète avec « · Délai moyen, peut varier ». Display convient au chiffre seul. Interligne 40 pour 36 (1,11) : serré pour les capitales accentuées (« É ») et risque de rognage sur Android. | Lisibilité ; Apple HIG (Large Title 34/41) | Spécimen Display sur « 23:15 » seul, chiffres tabulaires (`tnum`). Passer l'interligne à 44 (ou adopter 34/41). Valider sur la carte 1:470 et l'écran ETA, comme prévu. |
| 12 | Important | Note Arabe et RTL (7:340) ; Dimensions | La question de la police arabe est bien posée (spec question 2, note 7:340). Mais rien ne la prépare : pas de variable de famille de police, et les interlignes en pixels fixes rogneront les signes diacritiques arabes, qui demandent environ 20 à 25 % d'interligne en plus. | Standards §3.5 « arabe conçu dès le départ » | Créer une variable `font-family/sans` (STRING), et une collection « Langue » (modes fr / ar) pour la famille et les interlignes. Tester les deux polices candidates sur « Déclarer un sinistre » traduit, à 14 et 36. |
| 13 | Mineur | Couleurs sémantiques 5:12, bloc « Usages » | Les 36 usages sont une liste plate à 14 px, sous les deux panneaux, loin de leurs pastilles. Il faut faire des allers-retours pour lire un jeton. La pastille `background` est invisible sur le panneau Objet précieux. | Nielsen #6 reconnaître plutôt que se rappeler | Mettre l'usage sur la ligne de chaque pastille (3e ligne grise), supprimer le bloc. Contour `border` sur les pastilles de même couleur que leur panneau. |
| 14 | Mineur | Architecture des variables | (a) `primary-foreground` sert aussi pour « tout texte sur la carte holo » : deux rôles sur un jeton. (b) Les jetons de texte (`foreground`, `muted-foreground`, etc.) n'ont que TEXT_FILL : une icône vectorielle ne peut pas les prendre (inutile si les icônes sont des glyphes de police, à confirmer). (c) `spacing/*` a le scope WIDTH_HEIGHT, qui pollue les menus de largeur. (d) L'ombre Élévation/Carte (noir 6 %) n'est liée à aucune variable et disparaît en Objet précieux. (e) Les dégradés holo et cœur SOS n'existent qu'en 3 variables séparées, sans style de peinture. | Cohérence ; maintenabilité | (a) Ajouter `holo-foreground`. (b) Ajouter SHAPE_FILL aux jetons de texte, ou noter « icônes = glyphes ». (c) Garder GAP seul. (d) Variable `shadow` par mode. (e) Créer 2 styles de peinture « Dégradé/Holo » et « Dégradé/Cœur SOS » liés aux variables. |
| 15 | Mineur | Copie française : 7:172, 7:325, 7:340, 7:323 | Apostrophes droites et typographiques mélangées (« d'action » contre « d’effet », « jusqu'au » contre « jusqu’au »). « −2 % » écrit avec un trait d'union. « 14 px » dans les règles alors que le reste dit pt / dp. La carte holo d'exemple (7:334) dit « Fin : » quand la carte blanche dit « Valable jusqu’au », et n'affiche pas le statut en toutes lettres (décision du 10/12). Pas de spécimen de l'icône étincelle. | Cohérence ; décisions.md 10/12 | Apostrophe typographique partout, signe moins « − ». « 14 pt (iOS) / 14 sp (Android) ». Carte holo : « Actif · Valable jusqu’au 28/02/2027 · 3 bénéficiaires ». Ajouter l'icône `auto_awesome` à côté de la règle étincelle. |

Hors constats : le fichier n'est pas encore renommé (« AFA · Design System », spec question 6) ; la bibliothèque « AFA Design kits » reste à clarifier (question 5). Ces deux points sont correctement signalés dans la spec.

## CE QUI MARCHE (à garder)

1. **Architecture propre.** Primitives masquées et sans scope ; 36 jetons sémantiques tous en alias, les deux modes remplis ; styles de texte liés aux variables de taille et d'interligne ; toutes les couleurs et tous les traits des cadres de doc liés à des variables. C'est la bonne base pour NativeWind.
2. **Accessibilité pensée en amont.** Le tableau des contrastes est exact (vérifié indépendamment), les cas limites sont nommés (#0275C9 sur gris = 4,42, d'où `link` = #026FBE ; SOS à 1,84 en Objet précieux compensé par l'anneau blanc), et `input` est distinct de `border` pour atteindre 3:1.
3. **Règles du projet respectées et rendues visibles.** Rouge réservé au SOS, « bénéficiaire », rien sous 14, Inter seule, Objet précieux limité à 3 moments : tout est appliqué dans les jetons et écrit sur la page, et les questions ouvertes (erreur, police arabe, Display) sont honnêtement signalées comme telles.
