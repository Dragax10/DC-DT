# Design system AFA · Fondations v0.2 (+ Verre)

10 décembre 2026 · Statut : **Fondations v0.2, en revue** (revue du lead par commentaires Figma, avant les composants).
Figma : fichier `0nyPJyWqsfgiuOHb2BlRfT` (« AFA · Design System »).
Sources : `decisions.md` (entrées du 08/12 au 10/12), `ui/2026-12-09-prompt-app-ios.md` sections 1 et 2, référence 1:466 / 1:470 / 1:575 du fichier « AFA app design » (lecture seule).
v0.2 applique la revue `reviews/2026-12-10-design-system-fondations.md`, sauf le choix de la couleur d’erreur (décision du lead).
Ajout du 10/12 : le verre devient une matière visible (section **Verre 24:3**, jetons glass-*, styles Verre/*). Valeurs extraites en lecture seule de 1:575 (bouton SOS) et 1:466 (encart 1:485, barre 1:553) ; le fichier du lead n’a pas été modifié.

## Structure du fichier

| Page | Contenu | Nœud |
|---|---|---|
| Couverture | Cadre « Couverture » : titre, Version 0.2 · 10/12/2026, « Fondations v0.2, en revue » | 0:1 / 8:2 |
| Fondations | En-tête 15:2 · Couleurs sémantiques 15:12 · Contrastes 16:2 · **Décision du lead · Couleur d’erreur 16:514** · Couleurs primitives 17:2 · Typographie 17:238 · Espacements, rayons et tailles 17:346 · Élévation et matières 18:2 · **Verre 24:3** · Code · NativeWind 18:36 · Règles et notes 18:86 | 3:2 |
| Explorations · Thèmes contrat | Explorations des thèmes de carte par type (voir « Thèmes contrat ») | 32:2 / 32:3 |
| Composants · Patterns AFA · Documentation | vides | 3:3 · 3:4 · 3:5 |

Tous les cadres de documentation sont liés aux variables : couleurs, espacements (gap et marges internes) et rayons. Aucun cadre ne rogne son contenu.

## Collections

| Collection | Modes | Variables | Publication |
|---|---|---|---|
| Primitives | Valeur | 61 couleurs (dont 16 avec transparence) | masquées, scopes vides |
| Sémantique | **Clair** · **Objet précieux** | 66 couleurs (dont 7 glass-*), toutes en alias des primitives | publiées |
| Dimensions | Valeur | 45 (espacements, tailles, rayons, traits, typographie, flou, familles de police) | publiées |

Syntaxe de code WEB : `var(--nom)` en kebab-case (`var(--card-foreground)`, `var(--spacing-4)`, `var(--ring-width)`). iOS et Android vides (React Native).

**Objet précieux n’est pas un thème sombre général.** Il s’applique à un conteneur, sur 3 moments : carte et en-tête du détail d’un contrat, heure d’arrivée estimée (ETA), SOS. Tout le reste est en Clair.

### Primitives

| Groupe | Variables |
|---|---|
| Blanc | white #FFFFFF |
| Gris | grey/50 #F5F6F8 · 100 #EEF0F3 · 200 #E6E8EC · 300 #D5D9DF · 400 #7A848F · 500 #6B7580 · 600 #55606C · 900 #1E2A36 |
| Bleu AFA | blue/50 #EAF4FC · 300 #4DB3E6 · 500 #0275C9 · 600 #026FBE · 700 #015A9E |
| Bleus profonds | deep/100 #C5D2EC · 200 #9AAAD0 · 300 #6F8AC9 · 500 #2564D4 · 600 #1E4BC0 · 700 #153DA5 · 750 #2E4A8C · 800 #152B6C · 900 #0D1B5D · 950 #06143D |
| Marine | navy/500 #1F4E80 · navy/950 #0B2A45 (ombres du verre) |
| Rouge SOS (SOS seulement) | sos/300 #E42A44 · 400 #C41732 · 500 #981222 · 700 #730B20 |
| Vert | green/50 #E7F6EE · 400 #3CC48A · 500 #1E9E6A · 700 #157A52 · 950 #0B3524 |
| Ambre | amber/50 #FFF4D6 · 300 #FFD27A · 700 #8A5A00 · 900 #3D2800 |
| Orange brûlé (erreur, option A) | orange/50 #FFF1E8 · 400 #FB923C · 700 #C2410C · 950 #3B1A0E |
| Rose foncé (erreur, option B, en attente) | rose/50 #FDF2F8 · 400 #F472B6 · 700 #BE185D |
| Transparences | alpha/grey-900-48 (#1E2A36 · 48 %) · alpha/deep-950-64 (#06143D · 64 %) · alpha/white-72 · alpha/deep-800-72 (#152B6C · 72 %) · alpha/white-16 · verre : alpha/white-62 · 85 · 55 · 60 · alpha/deep-950-40 · deep-950-85 · alpha/deep-800-85 · alpha/ice-26 (#C6DFFF · 26 %) · alpha/ink-16 · ink-10 (#0B2A45) |

### Sémantique (Clair · Objet précieux)

N = nouveau en v0.2. Scopes : fond = FRAME_FILL + SHAPE_FILL ; texte = TEXT_FILL ; trait = STROKE_COLOR ; effet = EFFECT_COLOR.

| Jeton | Clair | Objet précieux | Scopes | Usage |
|---|---|---|---|---|
| **Surfaces et texte** | | | | |
| background | #F5F6F8 grey/50 | #0D1B5D deep/900 | fond | Fond des écrans |
| foreground | #1E2A36 grey/900 | #FFFFFF | texte | Texte principal, icônes (glyphes) |
| card | #FFFFFF | #152B6C deep/800 | fond | Cartes, en-tête |
| card-foreground | #1E2A36 | #FFFFFF | texte | Texte sur carte |
| muted | #EEF0F3 grey/100 | #06143D deep/950 | fond | Surfaces discrètes |
| muted-foreground | #55606C grey/600 | #C5D2EC deep/100 | texte | Dates, détails |
| border | #E6E8EC | #2E4A8C deep/750 | trait, fond | Filets décoratifs |
| overlay N | #1E2A36 · 48 % | #06143D · 64 % | fond | Voile sous une feuille |
| **Actions** | | | | |
| primary | #0275C9 | #0275C9 | fond | Bouton principal |
| primary-foreground | #FFFFFF | #FFFFFF | texte | Texte du bouton principal |
| primary-hover N | #026FBE | #026FBE | fond | Survol (clavier, souris) |
| primary-pressed N | #015A9E | #015A9E | fond | Pressé |
| secondary | #EEF0F3 | #153DA5 | fond | Bouton secondaire |
| secondary-foreground | #1E2A36 | #FFFFFF | texte | |
| secondary-hover N | #E6E8EC | #1E4BC0 | fond | |
| secondary-pressed N | #D5D9DF | #2E4A8C | fond | |
| link | #026FBE | #4DB3E6 | texte, forme | Liens, onglet actif, accents |
| disabled N | #EEF0F3 | #2E4A8C | fond | Fond désactivé |
| disabled-foreground N | #6B7580 | #9AAAD0 | texte | Texte désactivé (exempté ; 4,10 et 3,65:1) |
| disabled-border N | #E6E8EC | #2E4A8C | trait | |
| **Focus et champs** | | | | |
| input | #7A848F | #6F8AC9 | trait | Contour des champs (≥ 3:1) |
| ring | #0275C9 | #4DB3E6 | trait, effet | Anneau de focus |
| ring-offset N | #F5F6F8 (= background) | #0D1B5D (= background) | trait, effet | Bande de 2 pt entre l’élément et l’anneau ; sur une carte, utiliser card |
| **Retours et statuts** | | | | |
| success N | #157A52 green/700 | #3CC48A green/400 | fond | Indicateur plein (coche). Texte dessus : blanc (5,33:1) / grey/900 (6,57:1) |
| success-foreground N | #157A52 | #3CC48A | texte | « Dossier envoyé » |
| success-muted N | #E7F6EE | #0B3524 | fond | Fond d’alerte succès ; contour success obligatoire en Objet précieux |
| destructive | #C2410C | #FB923C | fond, texte, trait | Erreur (option A, **en attente de décision**) |
| destructive-foreground | #FFFFFF | #1E2A36 | texte | |
| destructive-muted | #FFF1E8 | **#3B1A0E orange/950** (était deep/950) | fond | Fond d’alerte erreur ; contour destructive obligatoire en Objet précieux |
| warning | #FFF4D6 | #FFD27A | fond | Pastille « Expire bientôt » |
| warning-foreground | #8A5A00 | #3D2800 | texte | |
| info | #EAF4FC | #153DA5 | fond | |
| info-foreground | #015A9E | #FFFFFF | texte | |
| status-active | #1E9E6A | #3CC48A | **fond seulement** (TEXT_FILL retiré) | Point « Actif ». Libellé en foreground |
| status-expired | #6B7580 | #7A848F | fond | Point « Expiré ». Libellé en foreground |
| **Marque** | | | | |
| brand-navy · brand-navy-foreground | #1F4E80 · #FFFFFF | idem | fond · texte | Toaster urgent |
| **SOS (rouge réservé au SOS)** | | | | |
| sos · sos-foreground | #981222 · #FFFFFF | idem | fond · texte | SOS uniquement |
| sos-pressed N | #730B20 | idem | fond | SOS pressé |
| sos-ring | #FFFFFF | idem | trait, fond | Anneau verre (porte le contraste en Objet précieux) |
| sos-core-start / mid / end | #E42A44 / #C41732 / #730B20 | idem | fond | Dégradé du cœur SOS |
| **Carte holographique** | | | | |
| holo-start / mid / end | #0D1B5D / #153DA5 / #2564D4 | idem | fond | Dégradé de la carte (1:470) |
| holo-foreground N | #FFFFFF | #FFFFFF | texte | Tout texte sur la carte holo |
| holo-panel | #06143D | idem | fond | Encart, à 40 % |
| holo-shadow | #152B6C | idem | effet | Ombre, à 34 % |
| **Composants** | | | | |
| tab-bar N | #FFFFFF · **85 %** | #152B6C · **85 %** | fond | Pilule en verre, flou blur/tab-bar (72 % en v0.2 : trop faible pour le texte, voir Verre) |
| tab-bar-border N | #E6E8EC | #FFFFFF · 16 % | trait | |
| bubble-agent · -foreground N | #FFFFFF · #1E2A36 | #152B6C · #FFFFFF | fond · texte | Bulle AFA |
| bubble-user · -foreground N | #0275C9 · #FFFFFF | idem | fond · texte | Bulle de la personne |
| offline · offline-foreground N | #1E2A36 · #FFFFFF | #EEF0F3 · #1E2A36 | fond · texte | Bandeau « Hors ligne · mis à jour à 14:32 » |
| skeleton N | #E6E8EC | #2E4A8C | fond | Chargement |
| **Verre** (nouveau, VariableID 22:13 à 22:19) | | | | |
| glass-fill | #FFFFFF · 62 % | #06143D · 40 % | fond | Matière décorative (anneau SOS, encart holo). Pas de texte dessus, sauf fond maîtrisé |
| glass-fill-text | #FFFFFF · 85 % | #06143D · 85 % | fond | Verre qui porte du texte (minimum 85 %) |
| glass-fill-opaque | #FFFFFF | #0D1B5D | fond | Repli « Réduire la transparence » et Android |
| glass-border | #FFFFFF · 55 % | #C6DFFF · 26 % | trait | Contour 0,7 à 1 pt |
| glass-highlight | #FFFFFF · 60 % | #FFFFFF · 16 % | effet | Reflet intérieur |
| glass-shadow | #0B2A45 · 16 % | idem | effet | Ombre de l’anneau SOS |
| glass-shadow-soft | #0B2A45 · 10 % | idem | effet | Ombre de la barre d’onglets |

### Dimensions

| Groupe | Variables | Scopes |
|---|---|---|
| Espacements (base 4) | spacing/1 = 4 · 2 = 8 · 3 = 12 · 4 = 16 · 5 = 20 · 6 = 24 · 8 = 32 · 10 = 40 · 12 = 48 ; spacing/screen-margin = alias de spacing/5 | GAP seul (WIDTH_HEIGHT retiré) |
| Tailles | size/touch-target 44 · size/sos 64 N · size/sos-glass 72 N · icon/sm 20 N · icon/md 24 N | WIDTH_HEIGHT |
| Traits N | stroke/1 = 1 · stroke/2 = 2 · ring-width = 2 · ring-offset-width = 2 | STROKE_FLOAT |
| Flou N | glass-blur = 24 · glass-blur-ring = 7 · blur/tab-bar = alias de glass-blur | EFFECT_FLOAT |
| Rayons | radius/sm 8 · md 12 · lg 16 · xl 20 · 2xl 24 · holo 23 · full 9999 | CORNER_RADIUS |
| Tailles de texte | font-size/display 36 · title-screen 28 · title-card 22 · title-section 20 · action 17 · body 16 · small 14 | FONT_SIZE |
| Interlignes | line-height/display **44** (était 40) · title-screen 34 · title-card 28 · title-section 26 · action 22 · body 24 · small 20 | LINE_HEIGHT |
| Familles N | font-family/sans = « Inter » (liée à tous les styles de texte) · font-family/arabic = « à choisir » | FONT_FAMILY / aucun |

## Styles de texte (Inter seule, rien sous 14 pt / 14 sp)

Taille, interligne et famille liés aux variables. En React Native, `fontScale` est linéaire : chaque style a un plafond `maxFontSizeMultiplier`, et ses conteneurs ont une hauteur libre.

| Style | Taille / interligne | Graisse | Interlettrage | Plafond | Équivalent iOS | Usage |
|---|---|---|---|---|---|---|
| Display | 36 / 44 | Semi Bold | −2 % | 1,3 | Large Title (34/41) | Chiffre seul de l’ETA (« 23:15 », chiffres tabulaires) |
| Titre écran | 28 / 34 | Semi Bold | −1,5 % | 1,5 | Title 1 | « Bonjour, Sanaa » |
| Titre carte | 22 / 28 | Semi Bold | −1,5 % | 1,5 | Title 2 | Produit sur carte |
| Titre section | 20 / 26 | Semi Bold | 0 | 1,5 | Title 3 | « Mes contrats » |
| Ligne d’action | 17 / 22 | Medium | 0 | 2 | Body | Lignes de liste |
| Corps | 16 / 24 | Regular | 0 | 2 | Callout | Texte courant |
| Corps fort | 16 / 24 | Semi Bold | 0 | 2 | Callout | Mots clés ; phrase ETA complète |
| Secondaire | 14 / 20 | Regular | 0 | 2 | Subheadline (ramené à 14) | Dates, détails |
| Statut | 14 / 20 | Semi Bold | 0 | 1,5 | Subheadline | Pastilles |
| Onglet | 14 / 20 | Medium | 0 | 1,3 + grand aperçu | Subheadline | Barre d’onglets : au-delà du plafond, appui long = Large Content Viewer (iOS), équivalent Android à prévoir |
| Lien majuscules | 14 / 20 | Bold | +4 %, majuscules | 2 | Subheadline | « DÉCLARER UN SINISTRE » |

Arabe : les interlignes devront grandir de 20 à 25 % (signes diacritiques). Une collection « Langue » (fr / ar) portera la famille et les interlignes quand la police arabe sera choisie.

## Styles d’effet et de peinture

| Style | Valeur |
|---|---|
| Élévation/Carte | Ombre portée noir 6 %, y 8, flou 24 |
| Élévation/Carte holo | Ombre portée holo-shadow (#152B6C) à 34 %, y 8, flou 22 |
| Dégradé/Holo N | Linéaire holo-start → holo-mid (55 %) → holo-end, arrêts liés aux variables |
| Dégradé/Cœur SOS N | Linéaire sos-core-start → sos-core-mid → sos-core-end, arrêts liés ; SOS uniquement |
| Élévation/Cœur SOS | Ombre portée #991221 · 40 %, y 4,15, flou 11,08 (valeurs de 1:575 ; SOS uniquement) |
| Verre/Reflet contour | Trait dégradé blanc 100 % → 0 % (45 %) → 55 %, 0,7 pt intérieur (contour de 1:575) |
| Verre/Reflet cœur SOS | Trait dégradé blanc 48 % → #FF9BA7 12 % → #6B0E1F 54 % (contour du cœur de 1:575) |

## Verre (section 24:3)

Le verre ne se lit que posé sur du contenu. La section montre trois scènes sur fonds chargés (dégradé holo, carte d’actualité, liste claire), avec libellé, jetons et valeurs sous chacune.

| Exemple | Nœud | Jetons | Style d’effet |
|---|---|---|---|
| Barre d’onglets flottante (Accueil · Contrats · SOS · Sinistres · Aide, icône + libellé, SOS surélevé 72 en verre + cœur 64 rouge) | 24:21 | tab-bar (85 %), tab-bar-border, onglet actif : icône et barre en link, libellé en foreground | Verre/Barre d’onglets |
| Bouton SOS en verre, affiché ×2, à cheval sur le holo et une liste (= 1:575) | 24:60 | glass-fill (62 %), Verre/Reflet contour 0,7 pt ; cœur Dégradé/Cœur SOS + Verre/Reflet cœur SOS 1 pt + Élévation/Cœur SOS | Verre/Anneau SOS |
| Encart en verre sur la carte holographique | 24:72 | glass-fill (Objet précieux, 40 %), glass-border, radius/lg, textes holo-foreground et muted-foreground | Verre/Panneau |

Styles d’effet :

| Style | Couches (de bas en haut) |
|---|---|
| Verre/Anneau SOS | Ombre portée glass-shadow (#0B2A45 16 %) x 0, y 5,54, flou 16,62 · Ombre intérieure glass-highlight (blanc 60 %) y 0,69, flou 6,92 · **Effet Verre natif Figma** : givre 6,92, réfraction 0,4, profondeur 11,08, angle de lumière −45°, intensité 0,8, dispersion 0,05 (valeurs exactes de 1:575) |
| Verre/Barre d’onglets | Ombre portée glass-shadow-soft (#0B2A45 10 %) y 10, flou 30 · Ombre intérieure glass-highlight y 1, flou 6 · Flou d’arrière-plan 24, lié à glass-blur |
| Verre/Panneau | Ombre intérieure glass-highlight (Objet précieux : blanc 16 %) y 1, flou 4 · Flou d’arrière-plan 24, lié à glass-blur |

Le givre de l’effet Verre natif ne peut pas être lié à une variable (refusé par l’API) : 6,92 est fixé, `glass-blur-ring` = 7 le documente. Couleurs des ombres et reflets liées aux jetons dans les trois styles.

**Accessibilité du verre.** Calcul au pire cas, sans compter le flou (qui n’est pas garanti, et absent sur Android) :

| Cas | Résultat | Règle |
|---|---|---|
| Clair, verre blanc 85 % sur noir | foreground 10,31:1 · muted-foreground 4,53:1 · icône link 3,69:1 | Texte possible |
| Clair, verre blanc 72 % (ancien tab-bar) sur noir | muted-foreground 3,22:1 | Échec : tab-bar passe à 85 % |
| Objet précieux, verre 85 % sur blanc | blanc 8,43 à 11,64:1 · muted-foreground 5,54:1 · #4DB3E6 3,57:1 (icône seulement) | Texte possible |
| Libellé actif en bleu sur verre Clair | exigerait 94 à 98 % d’opacité | Libellé actif en foreground ; le bleu reste sur l’icône et la barre (≥ 3:1) |
| Encart holo à 40 % (Objet précieux) | sur le dégradé holo : blanc 9,06:1 · muted 5,96:1 au pire point | Permis seulement sur fond maîtrisé ; échoue sur blanc |
| Anneau SOS blanc 62 % | décoratif | Aucun texte dessus |

- **Opacité minimale derrière du texte : 85 %** (`glass-fill-text`, `tab-bar`).
- **Repli « Réduire la transparence »** : `glass-fill-opaque` (Clair #FFFFFF, Objet précieux #0D1B5D). Flou et effet Verre retirés ; contour et ombre gardés. Échantillon dans la section.

**Écart avec la référence.** Dans 1:466, la pilule de la barre d’onglets (1:553) est blanche et **opaque** (100 %, sans flou), ombre #0B2A45 10 % y 10 flou 30, rayon 36, 353 × 72, onglets 66 × 72, emplacement SOS 77. Notre barre en verre était une proposition ; **le lead l’a validée le 10/12** (`decisions.md`). L’ombre reprend la référence. L’encart 1:485 n’a pas de flou non plus (#06143D 40 %, contour #C6DFFF 26 %, rayon 16) : on a ajouté le flou 24.

**Guillochis et sceau.** Le motif officiel « Holo · Motif de sécurité » de 1:470 est un composant distant que l’API n’a pas pu importer. La carte holo 18:15 et la scène 24:72 portent une **approximation** procédurale (ondes sinusoïdales, trait holo-foreground 0,5 pt, opacité 12 %, nœud 24:107). Le vrai motif et le sceau (logo en image) viendront avec le composant Carte holo.

## Focus

Anneau `ring` de 2 pt (`ring-width`), décalé de 2 pt (`ring-offset-width`) par une bande `ring-offset` (= background ; sur une carte, `card`). Sans décalage, l’anneau disparaît : ring sur primary = 1,00:1 (Clair) et 2,03:1 (Objet précieux) ; ring sur sos = 1,80:1 (Clair). Avec décalage : ring sur ring-offset = 4,42:1 (Clair) et 6,69:1 (Objet précieux) ; ring sur card = 4,78:1 et 5,59:1. Échantillons focalisés (bouton principal, SOS) dans 16:2.

## Contrastes (WCAG 2.2 AA)

Texte ≥ 4,5:1 ; interface ≥ 3:1. Calculés sur les valeurs des variables ; dans 16:2, le fond de chaque échantillon est le fond du calcul.

| Paire | Clair | Objet précieux | Seuil |
|---|---|---|---|
| foreground / background · card · muted | 13,49 · 14,59 · 12,78 | 15,77 · 13,17 · 17,87 | 4,5 |
| muted-foreground / background · card · muted | 5,93 · 6,41 · 5,61 | 10,36 · 8,66 · 11,75 | 4,5 |
| primary-foreground / primary · primary-pressed | 4,78 · 7,10 | idem | 4,5 |
| secondary-foreground / secondary | 12,78 | 9,36 | 4,5 |
| link / background · card · muted | 4,83 · 5,22 · 4,58 | 6,69 · 5,59 · 7,58 | 4,5 |
| success-foreground / card · background · success-muted | 5,33 · 4,93 · 4,78 | 5,93 · 7,10 · 6,10 | 4,5 |
| destructive / background · card · destructive-muted | 4,79 · 5,18 · 4,69 | 6,97 · 5,82 · 6,92 | 4,5 |
| destructive-foreground / destructive | 5,18 | 6,45 | 4,5 |
| warning-foreground / warning | 5,41 | 9,82 | 4,5 |
| info-foreground / info | 6,37 | 9,36 | 4,5 |
| brand-navy-foreground / brand-navy | 8,54 | 8,54 | 4,5 |
| sos-foreground / sos | 8,59 | 8,59 | 4,5 |
| holo-foreground / holo-start · mid · end | 15,77 · 9,36 · 5,45 | idem | 4,5 |
| bubble-agent-foreground / bubble-agent | 14,59 | 13,17 | 4,5 |
| bubble-user-foreground / bubble-user | 4,78 | 4,78 | 4,5 |
| offline-foreground / offline | 14,59 | 12,78 | 4,5 |
| status-active / card (point) | 3,41 | 5,93 | 3 |
| status-expired / card (point) | 4,69 | 3,47 | 3 |
| input / card · background | 3,80 · 3,52 | 3,86 · 4,62 | 3 |
| ring / ring-offset · card | 4,42 · 4,78 | 6,69 · 5,59 | 3 |
| ring / primary (sans décalage) | 1,00 → interdit | 2,03 → interdit | 3 |
| ring / sos (sans décalage) | 1,80 → interdit | 3,64 | 3 |
| sos / background | 7,94 | 1,84 → compensé par sos-ring (15,77:1) | 3 |
| sos / card (barre d’onglets) | 8,59 | 1,53 → compensé par sos-ring (13,17:1) | 3 |
| sos-ring / sos | 8,59 | 8,59 | 3 |

En Clair, l’anneau sos-ring est invisible sur le fond (1,08:1) : c’est le cœur rouge qui porte le contraste. En Objet précieux, c’est l’inverse.

Interdits (affichés dans 16:2) :
1. `link` sur `holo-mid` (3,97:1) : sur la carte holo, tout texte en `holo-foreground`.
2. #0275C9 en texte sur `background` Clair (4,42:1) : les liens utilisent `link` #026FBE.
3. `status-active` / `status-expired` en texte (3,41:1 sur card, 3,16:1 sur background en Clair) : points seulement.
4. Bouton `primary` sans libellé sur `card` Objet précieux (contour 2,75:1).
5. Anneau de focus sans décalage.

## Code · NativeWind (React Native)

1. **Variables CSS en canaux RVB** séparés par des espaces, sans hex : `:root { --background: 245 246 248; --primary: 2 117 201; }`. Dans `tailwind.config.js` : `background: 'rgb(var(--background) / <alpha-value>)'`. Les modificateurs d’opacité marchent : `bg-holo-panel/40`. Les jetons qui portent déjà une opacité (overlay, tab-bar, tab-bar-border, glass-*) sont exportés en rgba complet.
2. **Objet précieux s’applique à un conteneur.** Clair sur `:root` ; Objet précieux redéfinit les mêmes variables sur un sous-arbre : classe `.theme-precieux` ou `vars()` de NativeWind sur la `View` du moment fort. Pas de bascule globale, aucun lien avec le mode sombre du téléphone.
3. **Verre en React Native** (bloc 28:2). L’effet Verre natif de Figma (réfraction, dispersion) n’existe pas en React Native : c’est le rendu cible. En code :
   - iOS : `<BlurView>` d’`expo-blur` sous le contenu, puis un calque `glass-fill` par-dessus. `intensity` ≈ glass-blur × 2,5 (24 → 60 pour la barre et l’encart ; 7 → 20 pour l’anneau SOS), à régler sur appareil. `tint` : `light` en Clair, `dark` en Objet précieux (ou `systemChromeMaterialLight` / `Dark`).
   - Android : flou limité et coûteux (`experimentalBlurMethod`, API 31+). Par défaut, pas de flou : `glass-fill-opaque`, contour et ombre gardés.
   - Accessibilité : lire `AccessibilityInfo.isReduceTransparencyEnabled()` et écouter `reduceTransparencyChanged` ; si actif, `glass-fill-opaque` à la place de BlurView + glass-fill.
   - `const opaque = Platform.OS === 'android' || reduceTransparency;`
4. **Correspondance** :

| Figma | Tailwind / NativeWind | Valeurs |
|---|---|---|
| Sémantique | theme.extend.colors | 66 jetons en `rgb(var(--x) / <alpha-value>)`, groupés (primary: { DEFAULT, foreground, hover, pressed }) |
| spacing/* | theme.extend.spacing | 1: 4 … 12: 48, screen-margin: 20 |
| radius/* | theme.extend.borderRadius | sm 8, md 12, lg 16, xl 20, 2xl 24, holo 23, full 9999 |
| font-size + line-height | theme.extend.fontSize | display [36, 44], title-screen [28, 34], title-card [22, 28], title-section [20, 26], action [17, 22], body [16, 24], small [14, 20] |
| font-family/* | theme.extend.fontFamily | sans: Inter ; arabic: à choisir |
| stroke/*, ring-* | borderWidth, ringWidth, ringOffsetWidth | 1, 2 ; 2 ; 2 |
| icon/*, size/* | theme.extend.size | icon-sm 20, icon-md 24, touch 44, sos 64, sos-glass 72 |
| Styles d’effet | boxShadow ou style RN | à vérifier sur Android (elevation) |
| Verre/* · glass-* (ligne 28:5) | BlurView + classes bg-glass-* | couleurs glass-* ; glass-blur 24 et glass-blur-ring 7 (intensity ≈ × 2,5) |
| Styles de texte | composant `<Text variant>` | classes + maxFontSizeMultiplier par style |

## Règles (affichées dans 18:86)

1. Rouge SOS #981222 (et dégradé du cœur SOS) : SOS uniquement.
2. Jamais « proche » : « bénéficiaire ».
3. Aucun texte sous 14 pt (iOS) / 14 sp (Android) ; micro-impression décorative masquée pour les lecteurs d’écran.
4. Étincelle = suggestion : `auto_awesome` (spécimen affiché).
5. Erreur = icône cercle (`error`), avertissement = icône triangle (`warning`), toujours avec un texte. Encart d’erreur ou de succès en Objet précieux : contour obligatoire.
6. La couleur n’est jamais seule : point + libellé ; status-active / status-expired = points seulement.
7. Focus : anneau 2 pt décalé de 2 pt.
8. Objet précieux : 3 moments, sur un conteneur.
9. Cibles tactiles ≥ 44 × 44 pt (48 dp Android).
10. Texte sur verre : fond à 85 % minimum (ligne 28:9).
11. « Réduire la transparence » et Android : verre opaque, glass-fill-opaque (ligne 28:13).

Icônes : Material Symbols Rounded, glyphes de police (prennent les jetons de texte), 24 ou 20 pt, poids 400.
RTL : auto layout, espacements logiques start / end, icônes directionnelles inversées.

## Thèmes contrat (exploration, en attente du choix du lead)

Demande du lead (10/12) : un thème de carte par type de contrat, avec un motif lié. Page « Explorations · Thèmes contrat » (32:2, cadre 32:3), placée avant Composants. Rien n’est lié aux collections.

Invariants : structure de 1:470 (rayon 23, ombre holo, « Contrat n° », produit, statut en toutes lettres, encart en verre glass-fill + glass-border + Verre/Panneau), texte blanc ≥ 4,5:1. Pas de rouge. La couleur du thème est décorative, jamais pour du texte ni un statut. Le type se lit par motif + icône Material Symbols Rounded (flight, directions_car, health_and_safety) + mot, dans une pastille opaque en haut à droite.

Motifs (vecteurs, traits 0,8 pt holo-foreground, opacité de groupe 14 %, tiers droit seulement) : Voyage = globe, méridiens et arcs de vol en pointillés ; Auto = arcs de compteur et graduations ; Santé = ondes douces verticales (pas d’ECG). Règle : aucun texte dans le tiers droit, sauf la pastille de type et l’encart (blanc sous un trait du motif : 4,17:1 sur la fin du dégradé ; sous l’encart : ≥ 7,44:1).

| Option | Nœud | Idée | Marque | Reconnaissance | Accessibilité | Coût React Native |
|---|---|---|---|---|---|---|
| 1 · Motif seul | 32:8 | Même Dégradé/Holo partout, seul le motif change | Très forte | Moyenne (vignettes proches) | Inchangée (blanc ≥ 5,45:1) | Faible : un `<Svg>` par motif (react-native-svg), un LinearGradient |
| 2 · Motif + teinte | 33:2 | Motifs + glissement du dégradé dans la famille bleue | Forte (règle de teinte à fixer) | Meilleure, même en pile | Blanc ≥ 5,21:1 ; daltonisme ci-dessous | Faible : 3 jeux d’arrêts |
| Idée · zellige | 33:344 | Trame d’étoiles à huit pointes à 5 % sous toute la carte + motif du type | Ancrage marocain, à valider | Aucun gain | Pire point 4,95:1 (4,72:1 avec la teinte Santé) : plafond 5 % | Plus lourd : ~230 tracés, SVG en cache ou image pré-rendue |
| 4 · Carte en verre | 38:2 | Dalle teintée avec effet Verre natif, aura floue + motif dans la carte, encart 85 % | La plus « objet précieux » | Bonne (teinte + aura + motif) | Pire texte 6,68:1 mesuré ; repli opaque | Le plus élevé : réfraction impossible, aura en image pré-rendue, +2 à 3 jours |

Brouillon de primitives de l’option 2 (non créées, non liées ; arrêts aux positions de Dégradé/Holo) :

| Type | start | mid | end | Blanc sur start / mid / end |
|---|---|---|---|---|
| contract-voyage-* | #0A2A5E | #0E5794 | #126EAC | 13,95 / 7,47 / 5,45 |
| contract-auto-* | #12164A | #28307E | #3D47A8 | 16,94 / 11,57 / 7,88 |
| contract-sante-* | #0A2B52 | #0E5873 | #13778A | 14,19 / 7,89 / 5,21 |

Daltonisme (Machado 2009, ΔE CIE76 sur la fin du dégradé) : protanopie V/A 19,1 · V/S 22,8 · A/S 40,2 ; deutéranopie 15,8 · 22,7 · 36,7 ; tritanopie 14,9 · **5,8** · 18,9. Voyage et Santé se rapprochent en tritanopie : le motif, l’icône et le mot portent la différence. Distance au vert de statut ≥ 53,9, au rouge SOS ≥ 86.

### Option 4 · Carte en verre (38:2)

Demande du lead : une carte en verre, accessible, avec toutes les infos.

- **Matière.** Fond de carte opaque en dégradé foncé par type (Voyage #06183F → #0A2A5E, Auto #0B0F38 → #12164A, Santé #061F3C → #0A2B52). Dans la carte : aura floue de la couleur du type (Voyage #2E9BE0, Auto #6A70E8, Santé #25A6B5 ; ellipse 230 × 190, 55 %, flou 48 ; aura secondaire 30 %, flou 40) et motif du type à 18 %. Par-dessus : dalle teintée (teinte mid de l’option 2 à 25 %) avec reflet intérieur glass-highlight et **effet Verre natif** (givre 4, réfraction 0,6, profondeur 20, lumière −45° à 70 %, dispersion 0,08). Contour Verre/Reflet contour 1 pt, ombre Élévation/Carte holo. Lumière fixe, aucune animation ni inclinaison.
- **Infos.** Pastille type (icône + mot), pastille statut (point + mot : Actif, Expire bientôt, Expiré), nom du produit, « Contrat n° » + bouton copier (zone 46 × 46, « Copier le numéro du contrat »), encart glass-fill-text 85 % : « Valable jusqu’au … » + bénéficiaires (Auto : véhicule + plaque). Rien sous 14 pt.
- **Nœuds.** Accueil Voyage 38:6, Auto 38:60, Santé 38:124 ; pile 38:306 ; repli opaque (pile des 3) 38:442 ; contexte Objet précieux (en-tête C02, carte Santé « Expiré ») 38:447 / 38:452 ; contrastes 38:492 ; pour et contre 39:14.
- **Repli « Réduire la transparence » / Android.** Même carte, fond dégradé opaque, sans aura, sans dalle ni effet Verre ; encart glass-fill-opaque ; motif conservé.

Contrastes mesurés sur le rendu Figma réel (aura, réfraction et dispersion compris ; texte rendu invisible ; pixel le plus clair dans la boîte de chaque texte) :

| Élément | Voyage | Auto | Santé | Objet précieux | Repli opaque |
|---|---|---|---|---|---|
| Nom du produit (22 pt, sur la dalle) | **6,68** | 9,25 | 6,81 | 6,81 | ≥ 8,76 |
| Contrat n° (14 pt, sur la dalle) | 7,08 | 9,57 | 7,03 | 7,03 | ≥ 15,02 |
| Libellés des pastilles (fond holo-panel opaque) | 17,87 | 17,87 | 17,87 | 17,87 | 17,87 |
| Encart 85 % (validité, bénéficiaires / véhicule) | 15,88 | 16,30 | 15,88 | 15,88 | 15,77 |
| Icône copier sur le fond du bouton (non textuel, seuil 3) | 4,51 | 5,70 | 4,32 | 4,33 | ≥ 8,99 |

Contour des pastilles et du bouton : holo-foreground à 80 %, ≥ 6,7:1 contre la dalle (calcul). À 50 %, le contour ne passait pas 3:1 ; il a été relevé.

React Native : réfraction et dispersion impossibles. expo-blur ne floute que ce qui est derrière la vue, donc l’aura et le motif deviennent une image pré-rendue par type (PNG @2x/@3x, ~60 à 120 Ko) ou un SVG, sous un BlurView facultatif. Le reflet de bord devient un contour en dégradé. Coût : ~2 à 3 jours de plus que l’option 2. Android : sans BlurView, l’image pré-floutée suffit, le rendu est très proche (sans réfraction).

Recommandation précédente (remplacée par celle de l’option 5) : option 2 sur l’accueil, verre de l’option 4 pour l’en-tête C02.

### Option 5 · Verre Apple (43:2, en haut de la page 32:2)

Demande du lead : l’option 4 est une carte teintée opaque. Il veut un vrai verre clair, façon Liquid Glass d’Apple (références Mobbin : CLEAR Vault, carte Tide). Idée : la carte est presque transparente, et c’est le fond qui est riche.

- **Fond vivant (changement par rapport à 1:466).** Le haut de l’accueil (salutation, « Mes contrats », carte) passe sur un fond sombre de 451 pt de haut, arrondi en bas (24) : dégradé #0D1B5D → #153DA5, orbes floues aux teintes des types (cyan, indigo, turquoise, flou ~38), lueur #0275C9 sous la carte, motif du type qui traverse le bord droit. « Mes actions » et « Nouveautés » restent clairs. « Voir tout » devient un bouton de 44 pt. Mode Objet précieux explicite sur le fond.
- **Matière (variante A · Clair, retenue).** Remplissage blanc 5 % + reflet blanc en dégradé (16 % → 2 % → 6 %). Effet Verre natif : givre 2, réfraction 1, profondeur 40, lumière spéculaire (intensité 0,95), dispersion 0,2. Contour Verre/Reflet contour 1,2 pt, reflet intérieur (ombre intérieure blanche 50 %, y 1) et lueur basse (blanche 10 %, y −10, flou 28), ombre #06143D 40 % (y 20, flou 44). Variantes étudiées : B · Légèrement givré (blanc 10 %, givre 12), C · Clair teinté (teinte du type 14 %, givre 3).
- **Lisibilité.** « Voile de lisibilité » local dans la carte, côté texte seulement : dégradé #06143D 40 % → 28 % (0,62) → 0 (0,85). Règle : aucun orbe lumineux sous la colonne de texte ; les orbes sont posés sur le bord droit et les coins, où le verre les fait plier.
- **Infos.** Comme l’option 4 : pastille type (icône + mot), statut en mots, produit (28 pt), « Contrat n° » + bouton copier (44 × 44), « Valable jusqu’au », bénéficiaires (Auto : véhicule + plaque). Pastilles et bouton : fond holo-panel, contour blanc 80 %.
- **Nœuds.** Section 43:2. Accueil complet 390 × 844 : 44:2 (fond 44:3, carte héros 44:37, « Voir tout » 49:2, barre d’onglets en verre 44:101). Variantes A / B / C : 43:14, 43:73, 43:132. Trois types (A) : Voyage 43:194, Auto 43:253, Santé 43:322. Pile de 3 (verre sur verre, cartes de devant givre 10) : 45:5. En-tête C02 : 45:111 (carte 45:132). Repli opaque : 45:173 (« Voir tout » 49:3). Contrastes : 45:292. Note React Native et recommandation : 50:18 (50:19, 50:23). Pour et contre : 50:27.
- **Repli « Réduire la transparence » / Android.** Même composition ; la carte devient glass-fill-opaque, sans effet Verre ni flou ; pilule de la barre d’onglets opaque. « Réduire les animations » : lumière fixe (elle l’est déjà partout).

Contrastes mesurés sur le rendu Figma réel (orbes, réfraction, dispersion et reflets compris ; texte rendu invisible ; pixel le plus clair dans la boîte de chaque texte) :

| Élément | Mesure |
|---|---|
| Nom du produit (28 pt) | Accueil 11,02 · Voyage 12,29 · Auto 13,47 · Santé 13,30 · pile ≥ 10,13 · C02 12,69 · variantes B / C 10,66 / 11,60 · repli 15,77 |
| Contrat n° (14 pt) | ≥ 12,09 |
| Validité, bénéficiaires, véhicule (14 et 16 pt) | Pire **5,47** (« Bénéficiaires », Santé) · véhicule Auto 9,17 · dates ≥ 12,57 |
| Pastilles, bouton copier, « Voir tout » | 17,87 (fond rendu opaque) ; contours blancs 80 % ≥ 3:1 |
| En-têtes sur le fond | « Mes contrats » **5,33** · « Bonjour, Sanaa » 10,00 · « 9:41 » 10,11 · C02 titre 14,73, onglets 9,32 |
| Repli opaque | 15,77 partout |

Pire texte : **5,33:1** (« Mes contrats »). Corrigé en route : la première version avait un titre à 2,2:1 et « Voir tout » à 2,0:1 (orbes sous le texte). Toute nouvelle composition de fond doit être re-mesurée.

React Native (note 50:19) : le fond devient une image pré-rendue @2x/@3x par type (~150 à 250 Ko) ou un Canvas react-native-skia. BlurView (expo-blur) marche ici, car le fond est vraiment derrière la carte. Contour et reflet : dégradé + ombre intérieure simulée. Réfraction et dispersion : seulement avec Liquid Glass natif d’Apple (iOS 26) via un module natif, par ex. `expo-glass-effect` (**à vérifier** : disponibilité, API, version d’Expo), ou un shader Skia maison (déconseillé). Android : image + verre clair + voile, sans réfraction. Effort : base 3 à 4 jours ; + 2 à 3 jours pour Liquid Glass iOS 26 si le module se confirme ; Skia maison 5 à 8 jours de plus. **Conseillé : 5 à 7 jours.**

Recommandation du studio (cadres 50:23 et 36:2) : **option 5 pour la zone contrats de l’accueil et l’en-tête C02** ; c’est le seul « waouh » qui reste lisible, parce que le fond est à nous. En code : image de fond + BlurView partout, Liquid Glass iOS 26 en bonus, sans promettre la réfraction sur Android. Plan B si le lead refuse de changer le haut de l’accueil : option 2. Le zellige reste une piste à part. Le guillochis officiel de 1:470 reste à intégrer avec le composant Carte holo.

## Questions ouvertes pour le lead

1. **Couleur d’erreur (décision du lead, panneau 16:514).** Option A orange #C2410C / #FB923C (actuelle) ou option B rose #BE185D / #F472B6 (recommandée par la revue). Mes simulations (Machado 2009, ΔE CIE76) : en protanopie, l’orange et l’ambre d’avertissement se confondent (ΔE 1,2 ; la revue mesure 6,7 avec une autre méthode, même conclusion) ; le rose reste distinct (57,5). Distance au rouge SOS équivalente (28,4 contre 28,7). Les primitives rose/* sont prêtes : passer à B = changer deux alias (destructive, destructive-muted).
2. **Police arabe.** IBM Plex Sans Arabic ou Noto Sans Arabic. Variable `font-family/arabic` = « à choisir ».
3. **Display.** 36 / 44, chiffre seul. À valider sur la carte 1:470 et l’écran ETA.
4. **Bibliothèque « AFA Design kits ».** Visible dans l’organisation, ressemble à un kit shadcn générique, non réutilisée. À confirmer.
5. **Renommage du fichier.** L’API ne peut pas renommer le fichier : à faire à la main (« AFA · Design System »).
6. **Barre d’onglets sur Android.** Le grand aperçu (Large Content Viewer) n’existe que sur iOS : équivalent à définir.
7. ~~Barre d’onglets en verre ou opaque ?~~ **Tranché le 10/12 :** le lead valide la barre en verre (voir `decisions.md`).
8. **Motif de sécurité.** Le composant distant « Holo · Motif de sécurité » n’a pas pu être importé. Publier la bibliothèque qui le contient, ou le copier dans ce fichier, pour remplacer l’approximation 24:107.
9. **Thèmes contrat.** Option 5 (recommandée ; implique le fond sombre en haut de l’accueil, changement de 1:466) ou option 2 (plan B) ; 1 et 4 restent sur la page (32:2). Variante de verre A / B / C (A recommandée). Couche zellige oui / non.
10. **expo-glass-effect.** Vérifier le module Liquid Glass iOS 26 (existence, API, version d’Expo) avant de chiffrer définitivement la réfraction.
