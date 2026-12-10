# Prompt · Application iOS AFA (SwiftUI)

Version 1 · 9 décembre 2026. À coller tel quel dans une nouvelle session Claude Code ouverte sur le Mac, dans le dossier de l'app.
Joindre aussi les fichiers listés en section 0.

---

## Ton rôle

Tu es un développeur iOS senior, avec un œil de designer. Tu construis l'application mobile d'**Africa First Assist (AFA)** pour ses bénéficiaires, en **SwiftUI**, dans **Xcode**.

C'est un **prototype haute fidélité, navigable, avec des données fictives**. Il sert aux tests utilisateurs. Il n'y a pas de backend : tout passe par des services simulés que l'on pourra remplacer plus tard.

Travaille en autonomie jusqu'au bout. Compile souvent. Lance l'app dans le simulateur, fais des captures et compare-les aux références avant de dire qu'un écran est fini.

---

## 0. Fichiers fournis

| Fichier | À quoi il sert |
|---|---|
| `brief.md` | Le problème, le périmètre, les contraintes. Fait foi. |
| `standards.md` | Les règles UX, d'accessibilité et de notifications. |
| `personas.md` | Imane (24 ans), Youssef (38 ans), Hassan (62 ans). |
| `flows/2026-12-02-user-flows-a-jour.md` | Tous les parcours, écran par écran, avec les cas d'erreur. |
| `decisions.md` | Les décisions du responsable. En cas de conflit, l'entrée la plus récente gagne. |
| `Inter/*.ttf` | La police de l'app (Regular, Medium, SemiBold, Bold). |
| `MaterialSymbolsRounded.ttf` | Les icônes. |
| `logo-afa.svg` | Le logo. Si le fichier manque, mets un emplacement réservé, sans dessiner de logo. |
| `icones-3d/*.png` | 13 icônes 3D décoratives, dont panne, accident, santé et voyage. |
| Captures Lemonade (`roots/img1-4.png`) | La référence visuelle. |
| **Figma `tgdTiQ87ORt9qE1ADcS5l9` (« AFA app design »), cadre « A · Accueil · haut de page-chosen » (1:466)** | **Référence principale, choisie par le responsable le 10/12.** Elle prime sur tout le reste en cas de conflit. |
| Figma `zu5soLrhCl2QgFV1IIRdXM` | La page « 50 · UI Lemonade · lot 1 » sert de référence secondaire pour les composants. Les pages 10 à 12 contiennent les wireframes de tous les écrans. La carte holographique est le nœud 313:1196 (page 41). |

Si tu as accès au serveur MCP Figma, lis ces pages avant de coder. Si tu ne l'as pas, appuie-toi sur ce prompt et sur les captures.

---

## 1. Règles absolues

1. **Le rouge #981222 sert uniquement au SOS.** Il n'apparaît dans aucune erreur, aucun badge, aucune alerte.
2. **On ne dit jamais « proche ».** On dit « bénéficiaire », par exemple « Moi » ou « Un autre bénéficiaire ».
3. **Le SOS est un appel téléphonique.** L'app n'envoie aucune donnée au plateau : elle ouvre `tel:`. La position et le suivi arrivent ensuite par SMS, via des liens envoyés par le plateau.
4. **Dépannage : pas d'étapes, seulement l'heure d'arrivée estimée.** On affiche « Arrivée estimée vers 23:15 · Délai moyen, peut varier ». Pas de « Étape 2 sur 4 » ni de stepper. (Les dossiers sinistre, eux, gardent leurs étapes.)
5. **Les suggestions sont marquées d'une icône étincelle** (Material Symbols `auto_awesome`).
6. **On ne demande jamais une information qu'AFA possède déjà** : identité, contrat, véhicule. On l'affiche et la personne confirme.
7. **On classe les sinistres par événement, pas par contrat.** La personne choisit ce qui s'est passé, jamais le contrat.
8. **Le décès a son propre ton** : calme, pas de minuteur, appel et rappel visibles dès le début.
9. **Rien n'est envoyé avant « Confirmer et envoyer ».** La personne peut toujours modifier une réponse ou recommencer.
10. **WCAG 2.2 AA** au minimum (voir section 5).
11. **Pas de texte de remplissage.** Utilise de vrais textes français. Le contenu inventé (actualités, par exemple) commence par « [Exemple] ».

---

## 2. Direction visuelle : Lemonade, transposé à AFA

Notre référence d'interface est **Lemonade**. On reprend sa manière : fond gris très clair, grandes cartes blanches aux coins très arrondis, ombres douces, beaucoup d'air, une seule action principale par zone, un ton humain. Notre bleu remplace leur rose.

Ne copie ni leurs illustrations, ni leurs textes, ni leur logo.

### Couleurs (thème clair)

| Token | Valeur | Usage |
|---|---|---|
| `bg` | #F5F6F8 | Fond des écrans |
| `surface` | #FFFFFF | Cartes, barre de navigation, en-tête |
| `textPrimary` | #1E2A36 | Titres, texte (14,6:1) |
| `textSecondary` | #55606C | Texte secondaire (6,4:1 sur blanc) |
| `brand` | #0275C9 | Bleu AFA : boutons, onglet actif, liens sur blanc (4,8:1) |
| `brandOnGrey` | #026FBE | Liens posés sur `bg` (#0275C9 n'y atteint que 4,4:1) |
| `navy` | #1F4E80 | Toaster urgent, détails |
| `sos` | #981222 | SOS seulement (blanc dessus : 8,6:1) |
| `statusActive` | #1E9E6A | Point « Actif » (élément non textuel, 3:1) |
| `statusExpired` | #6B7580 | Point « Expiré » |
| `warnText` / `warnBg` | #8A5A00 / #FFF4D6 | Pastille « Expire bientôt » (5,4:1) |
| `divider` | #E6E8EC | Filets |

**Thème sombre, à prévoir dès le départ :** les accents et les liens passent en #4DB3E6. Les boutons restent #0275C9 avec un texte blanc. Le SOS garde #981222 avec un anneau clair. Vérifie chaque contraste.

### Typographie : Inter uniquement

| Style | Taille / graisse | Usage |
|---|---|---|
| Titre écran | 28 SemiBold, interlettrage −1,5 % | « Accueil », « Mes contrats » |
| Titre carte | 22 SemiBold, interlettrage −1,5 % | Nom du produit |
| Titre section | 20 SemiBold | « Mes contrats », « Plus d'actions » |
| Ligne d'action | 17 Medium | Lignes de liste |
| Corps | 16 Regular / SemiBold | Texte courant |
| Secondaire | 14 Regular | Dates, détails |
| Statut / onglet | 14 SemiBold / Medium | Pastilles, libellés de la barre |
| Lien majuscules | 14 Bold | « DÉCLARER UN SINISTRE » |

- Aucun texte sous 14 pt.
- Tous les styles suivent Dynamic Type (`relativeTo:`).

### Formes et espacements

- Marges d'écran : 20.
- Espace entre les cartes : 16. Entre les sections : 32.
- Rayon des cartes : 20 à 24. Boutons en pilule.
- Ombre des cartes : noir à 6 %, flou 24, décalage y = 8. Elle doit rester douce, jamais coupée par un conteneur.
- Icônes : Material Symbols Rounded, 24 pt, poids 400.

---

## 3. Composants à construire d'abord

Construis-les avant les écrans, chacun avec une `#Preview` qui montre toutes ses variantes.

1. **Barre de navigation flottante (`AFATabBar`).**
   - Une pilule blanche flottante, à 20 pt des bords, au-dessus de la zone de sécurité.
   - Ordre : Accueil · Contrats · **SOS** · Sinistres · Aide.
   - Chaque onglet a une icône **et** un libellé. L'onglet actif est en `brand`, avec une barre de 28 × 4 dessous.
   - Le SOS est un cercle de 64 pt en `sos`, avec « SOS » en blanc gras et un anneau blanc. Il dépasse de 20 pt au-dessus de la pilule.
   - La barre est présente sur tous les écrans principaux.
2. **Feuille SOS.**
   - Titre « Besoin d'aide ? ». Trois choix : **Appeler** (`tel:`, numéro du plateau), **Être rappelé**, **Chat**.
   - Le n° de contrat est rappelé, avec un bouton pour le copier.
   - Hors ligne, seul « Appeler » est actif, avec une explication.
3. **Toaster (`AFAToast`).**
   - Une carte blanche en haut de l'écran : cercle d'icône de 48 pt, message sur deux lignes avec les mots clés en SemiBold, croix de fermeture (cible de 48 pt).
   - Variante **Info** : cercle gris, « i » bleu.
   - Variante **Urgent** : cercle `navy`, « ! » blanc. Jamais de rouge.
4. **Carte contrat Lemonade (`ContractCard`).**
   - Ligne 1 : point et statut **en toutes lettres** (Actif / Expire bientôt / Expiré), puis le n° de contrat à droite.
   - Puis le produit en Titre carte (sur plusieurs lignes si besoin, jamais tronqué).
   - Puis « Valable jusqu'au 28/02/2027 », et dessous « 3 bénéficiaires ».
   - Un chevron. Toute la carte est cliquable.
5. **Carte holographique (`HoloContractCard`).**
   - Utilisée seulement en tête du détail d'un contrat. Aucune illustration ni icône 3D.
   - Ordre de lecture : produit et logo AFA, « Valable jusqu'au » avec la date en grand, « Depuis le » et « Bénéficiaires », n° de contrat avec un bouton « Copier ».
   - Fond : dégradé #06182C → #0B2A45 → #1F4E80 → #0275C9, plus des reflets irisés gardés dans le tiers droit (hors de la colonne de texte), un grain fin et un léger reflet qui suit l'inclinaison du téléphone (CoreMotion).
   - Contraste du texte ≥ 4,5:1 en tout point.
   - L'animation est coupée si « Réduire les animations » est actif.
6. **Ligne d'action** : icône dans un cercle gris de 48 pt, libellé, chevron, hauteur de 80, filets entre les lignes.
7. **Bloc « En cours »** : statut et heure d'arrivée estimée (règle 4), bouton « Suivre ».
8. **Bulle de chat et réponses rapides**, pour la déclaration.
9. **Bandeau hors ligne** : « Hors ligne · mis à jour à 14:32 ».
10. **Boutons** : principal (fond `brand`, texte blanc), secondaire (contour), lien. Hauteur d'au moins 48.

---

## 4. Écrans

Pour les textes exacts et les cas d'erreur, suis `flows/2026-12-02-user-flows-a-jour.md`. Chaque écran doit avoir ses états : chargement, vide, erreur, hors ligne.

### Accueil (référence : cadre 1:466 du fichier « AFA app design »)
- **En-tête blanc :** « Bonjour, Sanaa » (prénom de la personne) à gauche ; pilule « Nouveautés » avec un diamant bleu à droite. Pas de titre « Accueil ».
- **Carte contrat bleue holographique** en tête : dégradé #0D1B5D → #153DA5 → #2564D4, rayon 23, puce holographique en haut à droite, « Contrat n° » + numéro avec copie, produit en grand, puis un encart verre avec Date d'effet · Date de fin · Bénéficiaires. Plusieurs contrats : cartes empilées, à faire défiler.
- **« Mes actions »** : Déclarer un dossier · Historique des sinistres · Ajouter un contrat (bouton bleu rond).
- **« Nouveautés »** : carrousel horizontal de cartes (293 × 316).
- **SOS** : bouton verre surélevé de 72 pt, cœur rouge en dégradé #E42A44 → #C41732 → #730B20.
- Corrections à appliquer par rapport à la maquette : aucun texte sous 14 pt sur la carte (« Contrat n° » et les libellés y sont à 9 et 11) ; la micro-impression décorative à 3 pt est masquée pour VoiceOver ; le statut du contrat (Actif / Expire bientôt / Expiré) reste visible en toutes lettres ; titre du produit en Inter, pas en DM Sans.

#### Ancienne description (lot 1, à n'utiliser que si la référence ne dit rien)
- **En-tête blanc :**
  - à gauche, le profil ;
  - à droite, le bouton pilule « Nouveautés » (mégaphone et libellé) et « ? » ;
  - dessous, le titre « Accueil » centré.
- **Le contenu défile ; l'en-tête et la barre restent fixes.**
- Ordre :
  1. Le toaster, s'il y a une alerte (par exemple « Votre contrat Voyage **expire dans 30 jours.** »).
  2. Le bloc « En cours », s'il y a une demande.
  3. « Mes contrats » avec le lien « DÉCLARER UN SINISTRE », puis les cartes contrat.
  4. « Plus d'actions » : Ajouter un contrat · Historique des sinistres · Déclarer un sinistre.
  5. « Nouveautés » : cartes d'actualité AFA marquées « [Exemple] ».

### Contrats
- **Liste de cartes Lemonade.** Gère les cas un contrat, plusieurs contrats, et aucun contrat actif.
- **Détail d'un contrat :**
  - la carte holographique en tête ;
  - puis des onglets segmentés **Aperçu · Garanties · Bénéficiaires · Documents** ;
  - les garanties sont écrites en langage simple ;
  - un contrat expiré est en lecture seule ;
  - le détail est lisible hors ligne, avec « mis à jour le… ».
- **Renouvellement :** « Appeler mon conseiller ».
- **Ajouter un contrat :** rattacher un contrat existant en saisissant son numéro. Prévois les cas succès, contrat introuvable et déjà rattaché. On ne vend rien.

### SOS (UF1)
- Feuille SOS, puis « Après l'appel » : « Si votre appel a abouti, vous allez recevoir un SMS ».
- Être rappelé : le numéro est prérempli et modifiable. Prévois l'envoi réussi, avec un délai estimé, et l'échec.
- Chat SOS : un assistant, une question à la fois, avec « Appeler » toujours en haut.
- Page « Partagez votre position » : position refusée, envoi d'un repère, lien expiré.

### Déclarer un sinistre (UF2), en chat façon Lemonade
- Accueil du chat : « Rien n'est envoyé avant votre confirmation ».
- Les 7 étapes, avec « Étape n sur 7 » :
  1. Où êtes-vous ?
  2. Votre identité (affichée, à confirmer)
  3. Pour qui ? (Moi / un autre bénéficiaire)
  4. Que s'est-il passé ?
  5. Quand ?
  6. Votre téléphone
  7. Récapitulatif, avec « Modifier » sur chaque ligne
- Les événements proposés sont seulement ceux que couvrent les contrats de la personne :
  - véhicule : panne, accident, remorquage ;
  - santé : maladie, accident corporel, hospitalisation ;
  - voyage : bagages, papiers, retour anticipé ;
  - décès.
- Contrôles à prévoir :
  - un doublon déclaré dans les dernières 24 h ;
  - un dossier déjà en cours ;
  - un brouillon à reprendre ;
  - un cas non couvert (« Envoyer quand même », jamais bloqué) ;
  - le parcours décès.
- Puis l'envoi, avec ses états en cours, succès (référence SIN-… et SMS de confirmation) et échec (réponses gardées, « Réessayer », « Appeler »).
- Le SOS reste accessible en version compacte dans le chat.

### Sinistres (UF3)
- Onglets En cours / Historique. Prévois l'historique vide et la recherche par référence (trouvé ou introuvable).
- Dossier sinistre :
  - statut, étape actuelle, prochaine étape, délai ;
  - pièce demandée : quoi, pourquoi, comment ;
  - envoi d'une pièce (photo ou PDF) : en cours, succès, échec ;
  - dossier clos : remboursé (montant, documents) ou refusé (raison simple, « Appeler », « Voir mon contrat »).
- Demande d'assistance : heure d'arrivée seulement (règle 4), puis « Terminé ».

### Aide
- Numéros de l'assistance et des secours, au Maroc et à l'étranger. Ils fonctionnent hors ligne.
- Questions fréquentes.
- Contact du conseiller.

### Profil
- Langue (français / arabe).
- Préférences de notifications par type. Les notifications critiques ne peuvent pas être coupées.
- Thème clair / sombre / système.

### Nouveautés
- Une liste d'actualités AFA. Un point « non lu » sur le bouton de l'en-tête.

---

## 5. Accessibilité et langues (non négociable)

- Contraste ≥ 4,5:1 pour le texte et ≥ 3:1 pour les éléments d'interface. Vérifie chaque paire, dans les deux thèmes.
- Cibles tactiles ≥ 48 × 48 pt.
- Dynamic Type jusqu'à la taille AX3 sans texte coupé. Les mises en page passent en colonne si besoin.
- VoiceOver :
  - `accessibilityLabel` sur chaque icône seule ;
  - chaque carte contrat est lue comme un seul élément (« Assistance Auto, actif, valable jusqu'au 28 février 2027, 3 bénéficiaires ») ;
  - le SOS se lit « SOS, appeler l'assistance ».
- La couleur n'est jamais le seul indicateur d'un statut.
- Pas de compte à rebours lu par VoiceOver. « Réduire les animations » est respecté.
- **Arabe de droite à gauche dès le départ.**
  - Tous les textes sont dans un String Catalog (`Localizable.xcstrings`), en français et en arabe. Si une traduction arabe manque, laisse la clé à traduire et signale-la.
  - Les icônes directionnelles se retournent en arabe ; le logo, les numéros et le SOS, non.
  - Teste l'app avec la langue de l'app en arabe.

---

## 6. Architecture

- iOS 17 minimum, SwiftUI, `NavigationStack`, `@Observable`. Aucune dépendance externe.
- Organisation des dossiers :
  - `DesignSystem/` : tokens, polices, composants ;
  - `Features/` : Home, Contracts, SOS, Claims, Help, Profile, News ;
  - `Services/` : protocoles et implémentations simulées ;
  - `Mock/` : données de démo.
- Les polices sont déclarées dans `Info.plist` (`UIAppFonts`), et les couleurs dans l'Asset Catalog, avec leur variante sombre.
- Les données de démo reprennent les personas :
  - Youssef : Assistance Auto, AUTO-2026-0481, active jusqu'au 28/02/2027, 3 bénéficiaires ; et Assistance Voyage, VOY-2026-1127, expire bientôt (31/12/2026).
  - Un contrat expiré : VOY-2025-0874.
  - Un dossier sinistre en cours, avec une pièce demandée.
  - Une demande de dépannage en cours, arrivée estimée vers 23:15.
- Un **menu de démo caché** (appui long sur le titre « Accueil ») permet de basculer entre les scénarios : Youssef SOS, Imane déclare, Fatima suit, Hassan contrats, cas d'erreur, hors ligne, aucun contrat.

---

## 7. Comment travailler

1. Lis tous les fichiers de la section 0. Si tu as accès à Figma, ouvre aussi la page 50.
2. Écris un plan court : liste des écrans et ordre de construction. Ne pose une question que si une réponse change vraiment le travail.
3. Construis les tokens et les composants, avec leurs `#Preview`, et compile.
4. Construis les écrans dans cet ordre : Accueil, SOS, Contrats, Déclarer, Sinistres, Aide, Profil, Nouveautés.
5. Après chaque écran :
   - compile et lance l'app dans le simulateur iPhone 15 ou 16 ;
   - fais une capture avec `xcrun simctl io booted screenshot` ;
   - compare-la à la référence (Figma page 50 ou captures Lemonade) ;
   - corrige ce qui ne va pas : espacements, ombres coupées, texte coupé, mauvaise couleur.
6. Fais une passe finale :
   - en arabe ;
   - en Dynamic Type AX3 ;
   - en thème sombre ;
   - avec VoiceOver (Accessibility Inspector).
7. Écris un `README.md` : comment lancer l'app, les scénarios de démo, les écarts par rapport aux maquettes et leur raison, les questions ouvertes.

**Barre de qualité.** Ne présente rien de faible avec une liste d'excuses. Si un écran n'est pas au niveau de Lemonade, refais-le avant de le montrer. N'invente aucune donnée métier : délais, montants et règles de couverture viennent des fichiers fournis ou sont marqués « [Exemple] ».

## 8. Hors périmètre

- Vrai backend, authentification, paiements, vente de contrats.
- Version Android (plus tard, avec les mêmes tokens).
- Activation du compte et premier lancement (mis de côté par AFA).
