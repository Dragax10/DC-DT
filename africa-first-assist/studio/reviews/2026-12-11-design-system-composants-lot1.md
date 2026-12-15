# Revue critique · Design system AFA, Composants lot 1

11 décembre 2026 · Critic · Fichier Figma `0nyPJyWqsfgiuOHb2BlRfT`, page Composants 3:3.
Spec : `ui/2026-12-11-design-system-composants.md`. Lu aussi : fondations v0.2, 6 dernières décisions (09/12 au 10/12), ma revue des fondations du 10/12.
Méthode : captures des 11 sections du lot 1 et de la référence 1:466 ; lecture seule par API des 24 composants (propriétés, descriptions, tailles mini, enfants en position absolue, liaisons des anneaux de focus, styles de texte, 786 textes) ; contrastes recalculés (formule WCAG 2.x). Les composants du lot 2 ont été ignorés. Rien n'a été modifié.

## VERDICT : Prêt avec corrections

Le lot est solide. Les 24 composants sont en auto layout, décrits, et liés aux jetons. Leurs propriétés suivent les props React Native. Chaque composant interactif a un état Focus avec l'anneau décalé. Aucun texte sous 14. Aucun bloquant au sens strict. En revanche, **sept points importants doivent être réglés avant que le lead fasse sa revue** : deux sont des écarts WCAG (contrôle segmenté, contrôles pleins en Objet précieux), deux cassent le focus ou les libellés en usage réel (anneau rogné dans le Groupe de liste, barre d'onglets avec texte agrandi), et un contredit la référence validée 1:466 (en-tête accueil).

### Règles du projet

| Règle | Résultat |
|---|---|
| Rouge réservé au SOS | OK. Seul le Bouton SOS (80:518) et son instance dans la barre utilisent le rouge. Destructif = `destructive` orange. |
| Aucun texte sous 14 | OK. 786 textes : 0 sous 14. Le chiffre du Badge est en 14. |
| Cibles ≥ 44 | OK. Hauteur mini 44 sur tout ce qui est interactif (Bouton, Bouton icône, sélecteurs, Segment, Pilule Nouveautés, Titre de section) ; 48 pour l'Onglet ; 64 pour la Ligne de liste ; 72 pour l'Élément de barre et le SOS. |
| Focus sur chaque composant interactif | OK sur 13 jeux. Anneau `ring` + bande `ring-offset` liés aux jetons. Limites : constats 2 et 11. |
| « bénéficiaire » | OK. Aucune occurrence de « proche ». |
| Étincelle = suggestion | OK. Le diamant de Nouveautés n'est pas l'étincelle ; `auto_awesome` n'est pas détourné. |
| Inter seule | OK. Inter Regular, Medium, Semi Bold, plus la police d'icônes Material Symbols Rounded. |

### Contrastes vérifiés (échantillon)

| Paire | Clair | Objet précieux | Seuil | Verdict |
|---|---|---|---|---|
| Bouton Principal, texte / fond (Défaut · Pressé) | 4,78 · 7,10 | idem | 4,5 | OK |
| Secondaire et Tertiaire pressés, `link` / `muted` | 4,58 | 7,58 | 4,5 | OK (juste en Clair) |
| Destructif, texte / fond (Défaut · Pressé inversé) | 5,18 · 4,69 | 6,45 · 6,92 | 4,5 | OK |
| Désactivé, `disabled-foreground` / `disabled` | 4,10 | 3,65 | exempté | Lisible |
| Erreur de champ, `destructive` / background | 4,79 | 6,97 | 4,5 | OK |
| Contour de champ, case et radio éteintes, `input` / card · background | 3,80 · 3,52 | 3,86 · 4,62 | 3 | OK |
| Piste d'interrupteur éteinte / curseur blanc | 3,80 | 3,41 | 3 | OK |
| **`primary` (case cochée, radio, interrupteur allumé, Bouton icône Plein) / card** | 4,78 | **2,76** | 3 | **Échec en Objet précieux** (constat 3) |
| `primary` / background | 4,42 | 3,30 | 3 | OK |
| **Segment actif `card` / piste `muted`** | **1,14** | **1,36** | 3 | **Échec** (constat 1) |
| Libellés de la barre d'onglets sur verre 85 % (inactif · actif) | ≥ 4,53 · ≥ 10,31 | ≥ 5,54 · ≥ 8,43 | 4,5 | OK |
| Icône et barre actives `link` sur verre | ≥ 3,69 | ≥ 3,57 | 3 | OK |
| Pastilles : Info · Erreur · Succès · Expire bientôt | 6,37 · 4,69 · 4,78 · 5,41 | 9,36 · 6,92 · 6,10 · 9,82 | 4,5 | OK |
| Point « Actif » `status-active` / `muted` | **2,99** | > 7 | 3 | Juste sous le seuil (constat 13) |
| Lien dans le texte `link` / texte `foreground` | **2,8** | — | 3 (si la couleur seule distingue le lien) | Souligner les liens dans le texte (constat 5) |

## Constats

| # | Gravité | Où (nœud) | Problème | Principe | Correction |
|---|---|---|---|---|---|
| 1 | **Important** | Segment 78:513 · Contrôle segmenté 78:516 | Actif et Inactif ont la même graisse (Semi Bold 16). Rien ne les distingue sauf la couleur du texte (`foreground` / `muted-foreground`) et une pilule `card` sur piste `muted` à 1,14:1 (1,36:1 en Objet précieux). Pour un daltonien ou par soleil fort, on ne voit pas quel filtre est actif. | WCAG 1.4.1, 1.4.11 ; Nielsen #1 | Inactif en Medium, Actif en Semi Bold. Ajouter un contour `input` (stroke/1) à la pilule active, ou garder l'ombre et ajouter le contour seulement en Objet précieux. En RN : `accessibilityRole="tab"` + `accessibilityState={{ selected }}`. |
| 2 | **Important** | Groupe de liste 73:454 (`clipsContent` = vrai, rayon 8) + Ligne de liste 73:421, état Focus | L'anneau de focus de la ligne est dessiné à −4 autour de la ligne. Dans le Groupe, qui rogne son contenu pour garder le rayon, l'anneau est coupé à gauche et à droite sur toutes les lignes, et en haut et en bas sur la première et la dernière. Même effet en RN avec `overflow: 'hidden'`. | WCAG 2.4.7, 2.4.11 ; Nielsen #1 | Pour la Ligne de liste seulement, focus **intérieur** : bande `ring-offset` et anneau `ring` dans les limites de la ligne (inset 0 et 2), au lieu de l'extérieur. Ou ne plus rogner le Groupe et mettre le rayon sur la première et la dernière ligne. Montrer une ligne focalisée dans un Groupe. |
| 3 | **Important** | Case à cocher 70:248, Bouton radio 70:295, Interrupteur 70:346, Bouton icône Plein 64:207 ; exemple « Notifications » du bloc Objet précieux de 73:259 | Les fonds `primary` font 2,76:1 sur `card` en Objet précieux : c'est l'interdit n° 4 des fondations (« primary sans libellé sur card Objet précieux »). Le bloc Objet précieux de la section liste montre justement un interrupteur allumé sur une ligne `card`. | WCAG 1.4.11 ; cohérence avec les fondations | Créer un jeton `control-checked` (Clair = #0275C9 ; Objet précieux = #4DB3E6, coche et curseur en `foreground` Clair #1E2A36). Ou ajouter un contour `ring-offset` / blanc 1 pt sur les contrôles pleins en Objet précieux. Revérifier sur card et background. |
| 4 | **Important** | Barre d'onglets 80:781 / Élément 80:538 | Les libellés occupent déjà 58 à 59 pt dans des onglets de 68 (« Contrats », « Sinistres »). Le style Onglet est plafonné à 1,3 : à ce plafond, ils font ~77 pt et débordent ou se coupent. Le texte est en `WIDTH_AND_HEIGHT`, sans troncature. | WCAG 1.4.4, 1.4.10 ; Apple HIG (les libellés de la barre ne grandissent pas) | Plafonner le style Onglet à 1,0 dans la barre et compter sur le Large Content Viewer (appui long) sur iOS. Pour Android, définir l'équivalent (question 7 déjà ouverte). Corriger la règle dans les fondations (Onglet 1,3 → 1,0 pour la barre). Montrer un cas à 1,3 pour prouver que rien ne déborde. |
| 5 | **Important** | Bouton, variant Lien 61:325 ; Titre de section 75:425 ; spec question 6 | La spec dit « le Bouton Lien est souligné », mais `textDecoration` = NONE dans les deux tailles. Pour un « Voir tout » isolé, ce n'est pas grave. Pour un lien **dans un paragraphe**, `link` contre le texte `foreground` = 2,8:1 : la couleur seule ne suffit pas. | WCAG 1.4.1 ; Nielsen #4 | Voir la recommandation « Voir tout » plus bas. Corriger la spec. Ajouter un style de texte « Lien dans le texte » (Corps + souligné, `link`). |
| 6 | **Important** | Onglets 78:471 (défilants, rognés à 350) | « Documents » est coupé net : on ne voit qu'un fragment de « D » qui ressemble à « [ ». Ça ressemble à un bug plus qu'à une invitation à faire défiler. | Nielsen #1, #6 | Fondu de bord (dégradé `card` → transparent, 24 pt) côté fin, ou des marges qui laissent voir au moins 24 pt du dernier onglet. En RN : `ScrollView horizontal` + `scrollToIndex` sur l'onglet actif. En RTL, le fondu passe de l'autre côté. |
| 7 | **Important** (décision lead) | En-tête accueil 83:778 | « Bonjour, Sanaa » en Titre écran 28 passe sur 2 lignes (titre en Remplir, 135 pt). Avec un prénom long (« Mohammed-Amine ») ou du texte agrandi, il passera sur 3 lignes ou plus. Or la référence validée 1:466 (texte 1:546) affiche la salutation en **14 Bold majuscules**, sur une ligne. La pilule de 1:466 (1:547) a un fond gris, sans contour. | Décision du 10/12 (1:466) ; Nielsen #4 | Voir la recommandation plus bas. |
| 8 | Mineur | Bouton 61:325, Lien Grand / Lien Moyen | Les 10 variantes Lien Grand et Lien Moyen sont visuellement identiques (texte 16 Semi Bold, sans fond) ; seule la hauteur mini change (52 / 44). Elles gonflent le jeu à 50. | Cohérence ; maintenabilité | Une seule taille pour Lien (44) : 45 variantes. En RN, `size` est ignoré pour `link`. |
| 9 | Mineur | Bouton 61:325, Destructif · Pressé | L'état Pressé s'inverse (fond clair, contour orange) alors que les autres variantes foncent au Pressé. Le bouton semble « s'éteindre » sous le doigt. Contraste OK (4,69 et 6,92). | Nielsen #4 cohérence | Voir la recommandation plus bas. |
| 10 | Mineur | Pilule Nouveautés 83:776 | (a) Fond `card` + contour `border` (1,2:1 sur card), alors que 1:547 a un fond gris plein. (b) `showBadge` existe, mais aucune variante n'est montrée avec le badge. (c) Rien ne dit comment l'annoncer. | Cohérence avec 1:466 ; complétude | Fond `muted`, Pressé `secondary-pressed`, sans contour. Montrer l'instance avec badge. Doc RN : `accessibilityLabel="Nouveautés, 2 non lues"`. |
| 11 | Mineur | Champ 66:233 et Zone 66:272, Focus ; Élément de barre 80:538, Focus | (a) Rayons de focus non concentriques : champ en rayon 12, bande à −2 aussi en 12 (devrait être 14), anneau à −4 (devrait être 16). (b) L'anneau d'un élément de barre (76 pt de large) déborde sur ses voisins. | Polish ; WCAG 2.4.11 | (a) Rayon + 2 et + 4. (b) Mettre l'anneau à l'intérieur de l'onglet (inset 2), comme pour la ligne de liste. |
| 12 | Mineur | Case à cocher et Bouton radio, Désactivé · Non (70:248, 70:295) | Le contour `disabled-border` (#E6E8EC) sur background fait ~1,06:1 : la case vide disparaît. On ne sait plus qu'une option existe. Exempté par WCAG, mais gênant. | Nielsen #1 | Contour désactivé en grey/300 #D5D9DF (nouveau jeton `disabled-control-border`), ou garder `input` avec une opacité de 40 %. |
| 13 | Mineur | Pastille 75:492, Actif | Point `status-active` sur `muted` = 2,99:1 (3,41 sur card dans les fondations). Le mot « Actif » porte le sens, donc pas d'échec strict, mais la règle des fondations dit « point ≥ 3:1 ». | WCAG 1.4.11 (non requis ici) ; cohérence | Point en green/700 #157A52 (`success`) dans la pastille, ou ajouter la paire au tableau des contrastes avec la mention « décoratif ». |
| 14 | Mineur | Textes : description du Bouton 61:325 ; Zone de texte 66:272, Erreur ; Champ 66:233 ; En-tête 83:756 | (a) La description dit « la roue remplace l'action » ; le dessin garde le libellé (bon choix) : corriger le texte. (b) Zone de texte : aide « Facultatif » mais erreur « Décrivez la situation pour continuer », contradictoires. (c) Action de fin « copier » dans un champ **qu'on remplit** : l'exemple attendu est « effacer » (`close`). (d) Grille Destructif avec le libellé « Déclarer un sinistre » : mauvais signal. (e) En-tête accueil montré en Objet précieux, alors que l'accueil est toujours en Clair (décision du 10/12). | Nielsen #2, #9 ; décisions 10/12 | (a) « La roue s'ajoute devant le libellé ; le bouton est inactif et annonce "occupé" ». (b) Erreur « Ajoutez quelques mots, ou laissez vide » ou retirer « Facultatif ». (c) `close`, `accessibilityLabel="Effacer"`. (d) « Retirer ce bénéficiaire ». (e) Retirer l'en-tête accueil du bloc Objet précieux, ou le marquer « non utilisé ». |
| 15 | Mineur | Bouton SOS 80:518 ; Badge 75:526 | (a) Pas de propriété `accessibilityLabel` : « SOS » seul ne dit pas ce qui va se passer. (b) Badge Nombre fixé à 20 × 20 : « 12 » ou « 99+ » ne tiennent pas. | WCAG 2.5.3, 4.1.2 ; complétude | (a) Doc RN : `accessibilityLabel="SOS, appeler l'assistance d'urgence"` et un `accessibilityHint`. (b) Largeur mini 20, hug, rembourrage horizontal 6 ; au-delà de 9, « 9+ ». |

## Recommandations sur les choix et questions ouvertes de l'agent

| Sujet | Recommandation |
|---|---|
| **Bouton à 50 variantes** | Garder un seul jeu (une seule prop `variant` en RN, c'est juste). Mais retirer la taille pour Lien (constat 8) : 45 variantes. Pas besoin de découper en plusieurs composants. |
| **Destructif pressé inversé** | Acceptable en attendant la couleur d'erreur. Une fois A ou B tranché, ajouter **un** jeton `destructive-pressed` (A : orange/800 #9A3412, blanc dessus ≈ 7,3:1 ; B : rose/800 #9D174D) pour que le Pressé fonce comme les autres variantes. Coût faible, cohérence meilleure. |
| **Pilule Nouveautés (nouveau composant)** | Validé : le Bouton Secondaire ne peut pas donner un texte `foreground` avec un diamant bleu. Aligner sur 1:547 (fond `muted`, sans contour) et compléter le badge (constat 10). La signaler comme nouveau composant au lead. |
| **Rayon du Groupe de liste : 8 ou 20–24** | **Garder 8.** La référence choisie par le lead (1:466, « Liste d'actions » 1:503) est à 8. Lemonade a servi d'inspiration, mais 1:466 est la direction validée. Les cartes Nouveautés de 1:466 sont à 20 : ce rayon ira au futur composant Carte, pas à la liste. |
| **« Bonjour, Sanaa » sur deux lignes** | Ne pas garder le retour à la ligne. **Recommandé : revenir à 1:466**, salutation en 14 Bold majuscules (le style « Lien majuscules » existe déjà, en `foreground`), sur une ligne, `accessibilityRole="header"`. Ça règle la place, et le texte agrandi tient sur une ligne plus longtemps. En arabe, il n'y a pas de majuscules : garder la graisse seule. Plan B, si le lead tient au 28 : la salutation sur sa propre ligne, sous la rangée profil + Nouveautés. Ne pas réduire la pilule à l'icône : on perdrait le mot « Nouveautés ». À trancher par le lead, avec une capture des deux options. |
| **« Voir tout » souligné ?** | Pas de soulignement pour un lien d'action **isolé** (« Voir tout », position et graisse suffisent ; c'est un bouton). Soulignement **obligatoire** pour un lien **dans un paragraphe** (2,8:1 contre le texte). Aujourd'hui, rien n'est souligné : corriger la spec, et ajouter le style « Lien dans le texte » (constat 5). |
| **Fond de l'En-tête de page** | Règle : l'en-tête prend la surface de son écran. Accueil = `card` (comme 1:466), écran poussé = `background`. En Objet précieux (C02), `background` = deep/900 sous une carte holo : c'est cohérent. Au défilement, ajouter un filet `border` en bas. Le mettre dans la description du composant. |
| **`size/control-lg` = 52** | Oui, l'ajouter : deux composants l'utilisent déjà, et c'est la même valeur. |
| **Couleur d'erreur** | Pas de changement : ma recommandation du 10/12 (rose, option B) tient. Bonne nouvelle : tout est lié à `destructive`, donc passer à B ne demande rien côté composants. |
| **Barre d'onglets, Android** | À régler avec le constat 4 : sans Large Content Viewer, il faut un équivalent (info-bulle à l'appui long, ou libellés sur 2 lignes autorisés jusqu'à 1,3). |

### Cohérence avec 1:466 et les décisions

- **Barre d'onglets en verre** : conforme à la décision du 10/12 (85 %, contour, ombre de 1:553). Variante Opaque prévue pour Android et « Réduire la transparence ». La seule position absolue est la pilule de fond, qui est décorative. OK.
- **SOS 72 / 64** : anneau de verre 72, cœur 64, surélevé de 20, dégradé et reflets liés aux styles. Conforme à 1:575 et aux fondations. Les 0,7 non liés sont documentés.
- **En-tête accueil** : profil à gauche, comme décidé le 10/12. Mais la salutation (taille) et la pilule (fond) s'écartent de 1:466 (constats 7 et 10).

### Qualité des composants

- **Nommage** : propriétés en camelCase identiques aux props RN, valeurs en français, table de correspondance complète. Les icônes sont en INSTANCE_SWAP, limitées à `Icône/*`. Bon.
- **Auto layout et RTL** : vérifié sur les 24 composants. Les seules positions absolues sont les deux cadres de focus et la pilule de la barre d'onglets. Les chevrons et les flèches doivent être inversés en arabe : c'est écrit dans la spec, il faut aussi l'écrire dans la description de la Ligne de liste et du Bouton.
- **Descriptions** : présentes partout (164 à 849 caractères).
- **Manques** (à prévoir, pas bloquants pour ce lot) : compteur de caractères pour la Zone de texte (« 0 / 500 ») ; état Erreur pour la Case à cocher (ex. conditions non acceptées) ; doc RN sur la Ligne Interrupteur (une seule cible, `accessibilityRole="switch"` sur la ligne, interrupteur interne non focalisable).

## CE QUI MARCHE (à garder)

1. **Focus cohérent et visible partout.** Chaque composant interactif a un état Focus avec l'anneau 2 + 2 lié à `ring` et `ring-offset`, y compris le SOS et les onglets de la barre. C'est la correction de ma revue des fondations, bien appliquée.
2. **Statuts jamais par la seule couleur.** Point + mot pour les contrats ; icône de forme différente + mot pour Info, Erreur et Succès ; erreur de champ avec contour 2 pt, icône cercle et message qui dit quoi faire ; Chargement qui garde le libellé. Les messages d'erreur d'exemple sont concrets et utiles (« Vérifiez-le et réessayez »).
3. **Pensé pour le code.** Props alignées sur React Native, valeurs Figma → RN écrites, variantes Verre / Opaque pilotées par `Platform.OS || reduceTransparency`, 0 remplissage, trait, rayon ou espacement non lié. Le lot se traduit en NativeWind sans interprétation.
