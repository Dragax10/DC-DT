# Design system AFA · Composants, lot 1

11 décembre 2026 · Statut : **lot 1 construit, en revue** (à passer au critic, puis revue du lead par commentaires Figma).
Figma : fichier `0nyPJyWqsfgiuOHb2BlRfT`, page **Composants (3:3)**. Bibliothèque **non publiée**.
Sources : `ui/2026-12-10-design-system-fondations.md` (jetons, modes, verre), `decisions.md` (08/12 au 10/12), `ui/2026-12-09-prompt-app-ios.md` section 3.
Hors lot : carte contrat (le lead en discutera en dernier).

## Conventions

- **Noms de propriétés** : anglais neutre en camelCase, identiques aux props React Native (`variant`, `size`, `state`, `label`, `leadingIcon`, `showLeadingIcon`…). **Valeurs** en français (Principal, Grand, Défaut…). Table de correspondance ci-dessous.
- **`state`** regroupe les états d’exécution. En RN, Pressé et Focus viennent de `Pressable` ; Désactivé = `disabled` ; Chargement = `loading`.
- **Icônes** : 42 composants `Icône/<nom>` (Material Symbols Rounded 24, poids 400, glyphe de police). La couleur se règle sur le calque `glyphe` avec un jeton de texte. Les propriétés d’icône sont des INSTANCE_SWAP. Leurs valeurs préférées sont limitées aux composants `Icône/*`. En RN : `leadingIcon="arrow_forward"` (nom du glyphe).
- **Focus** : deux cadres décoratifs en position absolue, `Focus · décalage` (trait `ring-offset`, `ring-offset-width` 2, à −2) et `Focus · anneau` (trait `ring`, `ring-width` 2, à −4), avec contraintes « étirer ». Le contenu reste en auto layout. En RN : une `View` d’enveloppe avec bordure 2 + marge 2.
- **Modes** : chaque section est en Clair explicite. Un bloc « Objet précieux » montre des instances dans le mode `Objet précieux` (4:2), sans retouche.
- **RTL** : auto layout partout. Les seules positions absolues sont décoratives : anneaux de focus et pilule de fond de la barre d’onglets. Icônes directionnelles (flèches, chevrons) à inverser en arabe.
- **Textes de propriété partagés** : dans Figma, un texte lié à une propriété a la même valeur par défaut dans toutes les variantes. La Ligne de liste a donc « Historique des sinistres » partout dans sa grille. Les vrais exemples par type sont montrés juste en dessous.

## Composants

| # | Composant | Nœud | Variantes | Propriétés (RN) | Jetons principaux |
|---|---|---|---|---|---|
| 0 | Icône/* (42) | 57:11 → 57:175, section 57:6 | — | — | foreground, icon/md |
| 1 | **Bouton** | 61:325 (section 61:2) | 50 : variant Principal · Secondaire · Tertiaire · Lien · Destructif × size Grand (52) · Moyen (44) × state Défaut · Pressé · Désactivé · Focus · Chargement | label, showLeadingIcon, leadingIcon, showTrailingIcon, trailingIcon ; fullWidth = instance en « Remplir » | primary, primary-pressed, primary-foreground, link, muted, destructive, destructive-muted, destructive-foreground, disabled, disabled-foreground, disabled-border, spacing/1·2·5·6, radius/full, radius/sm (Lien), size/touch-target (minHeight Moyen), stroke/1 |
| 2 | **Bouton icône** | 64:207 (section 64:72) | 30 : variant Plein · Tonal · Transparent × size 48 · 44 × state (5) | icon, accessibilityLabel (calque masqué) | primary, primary-pressed, secondary, secondary-pressed, secondary-foreground, muted, foreground, disabled*, size/touch-target, radius/full |
| 3 | **Champ de texte** | 66:233 (section 66:159) | 5 : state Défaut · Focus · Rempli · Erreur · Désactivé | label, placeholder, value, helperText, errorText, showHelperText, showLeadingIcon, leadingIcon, showTrailingAction (+ Bouton icône imbriqué exposé) | card, input, destructive (contour 2 + icône `error` + message), disabled, disabled-border, muted-foreground, link (curseur), radius/md, spacing/1·2·4, size/touch-target, stroke/1·2 |
| 3b | **Zone de texte** | 66:272 | 5 : mêmes états | label, placeholder, value, helperText, errorText, showHelperText | idem ; hauteur min. 120 |
| 4 | **Case à cocher** | 70:248 (section 70:209) | 8 : checked Non · Oui × state Défaut · Pressé · Focus · Désactivé | label, showLabel | card, input (stroke/2), primary, primary-pressed, primary-foreground, muted, disabled*, radius/sm, icon/md |
| 4 | **Bouton radio** | 70:295 | 8 : selected Non · Oui × state (4) | label, showLabel | idem, radius/full |
| 4 | **Interrupteur** | 70:346 | 8 : value Non · Oui × state (4) | label, showLabel | primary, primary-pressed, input (piste éteinte), muted-foreground (pressé éteint), primary-foreground (curseur), disabled*, spacing/1, radius/full |
| 5 | **Ligne de liste** | 73:421 (section 73:259) | 16 : type Navigation · Valeur · Interrupteur · Destructif × state Défaut · Pressé · Focus · Désactivé | label, description, showDescription, icon, value (+ Interrupteur imbriqué exposé) | card, muted, secondary-pressed (cercle pressé), destructive, destructive-muted, muted-foreground, spacing/2·3·4, radius/full ; hauteur min. 64 |
| 5 | **Séparateur de liste** | 73:451 | — | — | border, spacing/3·4 (retrait 16 + 48 + 12) |
| 5 | **Groupe de liste** | 73:454 | — | (lignes en instances) | card, radius/sm, Élévation/Carte |
| 6 | **Titre de section** | 75:425 (section 75:422) | — | title, showAction (+ Bouton Lien exposé « Voir tout ») | foreground, spacing/4, size/touch-target |
| 7 | **Pastille** | 75:492 (section 75:453) | 12 : status Actif · Expire bientôt · Expiré · Info · Erreur · Succès × size Moyen (28) · Grand (36) | aucune (le mot vient du statut) | muted, foreground, status-active, status-expired, warning, warning-foreground, info, info-foreground, destructive-muted, destructive, success-muted, success-foreground, success, spacing/1·2·3·4, radius/full |
| 7 | **Pastille type** | 75:521 | 3 : type Voyage (`flight`) · Auto (`directions_car`) · Santé (`health_and_safety`) | aucune | muted, border, foreground, radius/full |
| 7 | **Badge** | 75:526 | 2 : type Nombre · Point | count | primary, primary-foreground, card (contour 2), radius/full |
| 8 | **Onglet** | 78:468 (section 78:451) | 4 : state Inactif · Actif · Pressé · Focus | label | foreground, muted-foreground, link (barre), muted (pressé), spacing/2·3·4 |
| 8 | **Onglets** | 78:471 | — (Aperçu · Garanties · Bénéficiaires · Documents, défilants, clip 350) | (instances) | border (filet) |
| 8 | **Segment** | 78:513 | 4 : state Inactif · Actif · Pressé · Focus | label | card + Élévation/Carte (actif), secondary-pressed, muted-foreground, size/touch-target, radius/full |
| 8 | **Contrôle segmenté** | 78:516 | — (En cours · Terminés) | (instances) | muted, spacing/1, radius/full |
| 9 | **Bouton SOS** | 80:518 (section 80:493) | 6 : state Défaut · Pressé · Focus × transparency Verre · Opaque | — | glass-fill / glass-fill-opaque, Verre/Anneau SOS, Verre/Reflet contour, Dégradé/Cœur SOS, sos-pressed, Verre/Reflet cœur SOS, Élévation/Cœur SOS, sos-foreground, size/sos-glass, size/sos, glass-shadow (Opaque) |
| 9 | **Élément de barre d’onglets** | 80:538 | 3 : state Inactif · Actif · Focus | label, icon | link (icône + barre 28 × 4 actives), foreground (libellé actif), muted-foreground (inactif), style Onglet |
| 9 | **Barre d’onglets** | 80:781 | 8 : active Accueil · Contrats · Sinistres · Aide × transparency Verre · Opaque | (Bouton SOS exposé) | tab-bar 85 % + Verre/Barre d’onglets (Verre) ; glass-fill-opaque + ombre glass-shadow-soft (Opaque) ; tab-bar-border, radius/full, spacing/1·5 |
| 10 | **Pilule Nouveautés** (nouveau) | 83:776 (section 83:756) | 3 : state Défaut · Pressé · Focus | showBadge | card, muted, border, link (diamant), foreground |
| 10 | **En-tête accueil** | 83:778 | — | title (+ profil et Nouveautés exposés) | card, spacing/screen-margin, spacing/2·3 |
| 10 | **En-tête de page** | 83:821 | 2 : titleStyle Centré · Grand | title, showAction (+ retour et action exposés) | background, spacing/1·2·3, size/touch-target |

`disabled*` = disabled, disabled-foreground, disabled-border.

## Correspondance Figma → React Native

| Composant | Composant RN | Props | Figma → RN |
|---|---|---|---|
| Bouton | `<Button>` | variant, size, disabled, loading, label, leadingIcon, trailingIcon, fullWidth, onPress | Principal→`primary`, Secondaire→`secondary` (contour), Tertiaire→`tertiary` (sans fond), Lien→`link`, Destructif→`destructive` ; Grand→`lg`, Moyen→`md` ; state Désactivé→`disabled`, Chargement→`loading` ; showLeadingIcon + leadingIcon → `leadingIcon` (absent = masqué) |
| Bouton icône | `<IconButton>` | variant, size, icon, accessibilityLabel, disabled, loading | Plein→`filled`, Tonal→`tonal`, Transparent→`ghost` ; 44→`md`, 48→`lg` |
| Champ de texte | `<TextField>` | label, placeholder, value, helperText, error, disabled, leadingIcon, trailingAction | Erreur → `error={errorText}` ; Rempli = `value` non vide ; Focus = focus natif |
| Zone de texte | `<TextArea>` | idem, `multiline` | — |
| Case à cocher | `<Checkbox>` | checked, label, disabled, onValueChange | Non/Oui → false/true |
| Bouton radio | `<Radio>` dans `<RadioGroup>` | selected, label, disabled | — |
| Interrupteur | `<Switch>` (maison) | value, label, disabled, onValueChange | — |
| Ligne de liste | `<ListRow>` | type, label, description, icon, value, switchValue, disabled, onPress | Navigation→`navigation`, Valeur→`value`, Interrupteur→`switch`, Destructif→`destructive` |
| Groupe de liste | `<ListGroup>` | children | Séparateur → `ItemSeparatorComponent` |
| Titre de section | `<SectionHeader>` | title, actionLabel, onActionPress | showAction = actionLabel présent |
| Pastille | `<StatusPill>` | status, size | Actif→`active`, Expire bientôt→`expiringSoon`, Expiré→`expired`, Info→`info`, Erreur→`error`, Succès→`success` ; Moyen→`md`, Grand→`lg` |
| Pastille type | `<TypePill>` | type | Voyage→`travel`, Auto→`auto`, Santé→`health` |
| Badge | `<Badge>` | count, dot | Nombre→`count`, Point→`dot` |
| Onglets / Onglet | `<Tabs>` | items, value, onChange | Actif = selected |
| Contrôle segmenté / Segment | `<SegmentedControl>` | values, selectedIndex, onChange | — |
| Bouton SOS | `<SOSButton>` | onPress, transparency | Verre→`glass`, Opaque→`opaque` (`Platform.OS === 'android' \|\| reduceTransparency`) |
| Barre d’onglets | `<AFATabBar>` (tabBar de React Navigation) | state, descriptors, navigation | active = route courante ; transparency comme le SOS |
| Pilule Nouveautés | `<NewsPill>` | hasUnread, onPress | showBadge→hasUnread |
| En-tête accueil | `<HomeHeader>` | firstName, onProfilePress, onNewsPress, hasUnreadNews | title = « Bonjour, » + firstName |
| En-tête de page | `<ScreenHeader>` | title, titleStyle, onBack, rightAction | Centré→`centered`, Grand→`large` |

## Choix de conception à relire

- **Bouton, 50 variantes** (au-dessus du plafond habituel de 30). On garde un seul jeu pour que `variant` corresponde à une seule prop RN.
- **Secondaire = contour `link`** (texte et trait). Pressé (Secondaire, Tertiaire, Lien) : fond `muted`, pas `secondary`. En Objet précieux, `link` sur `secondary` (#4DB3E6 sur #153DA5) donne environ 4,0:1 et échouerait ; sur `muted`, on a 7,58:1.
- **Destructif pressé** : il n’y a pas de jeton `destructive-pressed`. L’état s’inverse : fond `destructive-muted`, contour et texte `destructive` (4,69:1 Clair, 6,92:1 Objet précieux). Aucun jeton ajouté.
- **Chargement** : la roue `progress_activity` s’ajoute devant le libellé, qui reste lisible. En RN, `accessibilityState.busy`.
- **Champ** : action de fin = Bouton icône Transparent 44 imbriqué, d’où un rembourrage vertical de 4 et une hauteur min. de 52. Le focus = anneau 2 + 2 autour du champ, le contour `input` reste.
- **Interrupteur** : piste 52 × 32, curseur 24 (marge `spacing/1`), plus fin que celui d’iOS (51 × 31, curseur 27), parce qu’aucun jeton ne vaut 2. Pressé : curseur étiré à 30.
- **Pastilles** : les statuts de contrat ont un point + le mot. Info, Erreur et Succès ont une icône de 20 + le mot. Erreur et Succès ont un contour dans les deux modes : il est obligatoire en Objet précieux, et un contour par mode demanderait un jeton.
- **Barre d’onglets** : 350 de large (marges de 20). Onglets de 68 et emplacement SOS de 72, rembourrage `spacing/1`. Le SOS dépasse de 20 au-dessus de la pilule (rembourrage bas de l’emplacement : `spacing/5`).
- **Pilule Nouveautés** : nouveau composant. Le Bouton Secondaire impose un texte `link` ; la référence 1:466 a un diamant bleu et un texte foreground.

## Contrôle (audit use_figma, 11/12)

Périmètre : les 18 jeux de composants, les 6 composants seuls et les 42 icônes. 1 235 nœuds parcourus, instances comprises.

| Contrôle | Non liés |
|---|---|
| Remplissages | **0** (les remplissages par style de peinture, comme Dégradé/Cœur SOS, comptent comme liés) |
| Traits (couleur) | **0** (styles Verre/Reflet compris) |
| Rayons | **0** |
| Espacements (rembourrages et écarts) | **0** |
| Épaisseurs de trait | **14**, toutes = 0,7 sur l’anneau du Bouton SOS (6 dans le jeu, 8 héritées dans la Barre d’onglets). Valeur de 1:575 ; aucun jeton à 0,7, comme dans les fondations |
| Cadres de documentation (sections) | 0 remplissage, 0 espacement, 0 rayon non liés |

Valeurs fixes, sans jeton qui corresponde (hors audit) : hauteur min. 52 (Bouton Grand, Champ), 48 (Bouton icône 48, cercle de ligne, Onglet), 64 (Ligne de liste), 120 (Zone de texte), points de 8 et 10, barre d’onglet 28 × 4.

## Questions ouvertes

1. **Jeton `size/control-lg` = 52 ?** Utilisé par le Bouton Grand et le Champ de texte ; aujourd’hui en dur. À ajouter si le lead valide le 52.
2. **En-tête accueil** : avec la pilule Nouveautés (147) et le profil (44), « Bonjour, Sanaa » en 28 passe sur deux lignes à 390 de large. Garder (le texte n’est jamais tronqué), réduire la pilule à l’icône seule sous un seuil, ou passer le titre sur sa propre ligne ?
3. **Couleur d’erreur** : tout est lié à `destructive` (option A). Passer à B ne demande aucune retouche des composants.
4. **Rayon du Groupe de liste** : 8 (`radius/sm`) comme demandé ; les cartes Lemonade sont à 20–24. À confirmer.
5. **Fond de l’En-tête de page** : `background` ; l’En-tête accueil est sur `card` (1:466). À confirmer pour C02 en Objet précieux.
6. **« Voir tout »** : le Bouton Lien est souligné. À garder pour « Voir tout », ou réserver le soulignement aux liens dans le texte ?
7. **Barre d’onglets sur Android** : le grand aperçu reste à définir (question déjà ouverte dans les fondations).
