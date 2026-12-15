# AFA · Pack wireframes pour Claude Duet

Mis à jour le 15/12/2026. Ce dossier rassemble les **68 wireframes** de l'app bénéficiaire Africa First Assist (assistance auto, voyage et santé, Maroc). Il sert de contexte à Claude Duet.

- `img/`: un PNG par écran (393×852 en v2, 375×812 en v1).
- `planches/`: une planche par parcours (6 images). Utile si Duet limite le nombre d'images.
- Source : Figma « AFA · Wireframes » ([fichier](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/)). Les liens ci-dessous ouvrent chaque écran.

## Comment le donner à Duet

1. Joindre ce README.
2. Joindre les 6 planches (`planches/`), ou seulement les écrans utiles (`img/`).
3. Préciser la tâche. Exemple de message :

> Voici les wireframes de l'app AFA (README + planches). Lis d'abord le README, en particulier « Règles du projet » et « Statut ». Les écrans **v2** sont la référence. Les écrans **v1** montrent les parcours et les contenus, mais leur mise en page précède la direction visuelle choisie. Ma demande : …

## Statut : lire avant tout

| Préfixe | Statut | Que faire |
|---|---|---|
| `v2-` | **À jour.** Page « 60 · Wireframes v2 », lot 1 (Accueil + Contrats), adapté à l'accueil choisi par le lead (10/12). | Référence pour la structure et les contenus. |
| `v1-` | **Avant la direction A.** Pages 10 à 12, validées en gris en novembre et décembre. | Les parcours, les cas limites et les textes restent valables. La mise en page sera refaite en v2 (lots 2 à 4). |

- Ce sont des wireframes gris. Les couleurs, le verre et les visuels viennent du design system, pas d'ici.
- Les blocs en pointillés marqués « Proposition · à confirmer avec AFA » ne sont pas validés par le client.
- Les écrans v1 Accueil (A01–A03) et Contrats (C01–C03, C01b, C01c, E01, E02, E05, E10) sont **remplacés par la v2**. Ils ne sont pas dans ce pack.

## Règles du projet (non négociables)

- **Langue :** français. Ne jamais écrire « proche » : on dit « bénéficiaire » (« Moi » / « un autre bénéficiaire »).
- **Dépannage :** on affiche seulement l'heure d'arrivée estimée (« Arrivée estimée vers 23:15 · Délai moyen, peut varier »). **Pas d'étapes** (pas de « Étape 2 sur 4 »). Les étapes restent permises pour le suivi d'un **sinistre** (D20).
- **Rouge #981222 :** réservé au SOS. Jamais ailleurs.
- **Couleurs :** bleu AFA #0275C9, marine #1F4E80. **Police :** Inter, rien sous 14 px.
- **Suggestions de l'IA :** toujours marquées de l'icône étincelle (Material Symbols `auto_awesome`).
- **Navigation :** barre d'onglets flottante en verre, avec Accueil · Contrats · **SOS** (centre, rond, surélevé) · Sinistres · Aide. Icône + libellé.
- **Accessibilité :** WCAG 2.2 AA. Cibles de 44 pt minimum. Un statut n'est jamais montré par la seule couleur.
- **Tech :** React Native (NativeWind). Référence UI : Lemonade.

## Direction visuelle et design system

- **Direction A « L'objet précieux »** (choisie le 10/12) : un rendu sombre et immersif seulement sur 3 moments forts (carte et détail du contrat, arrivée estimée, SOS). Tout le reste est clair, façon Lemonade.
- **Accueil de référence :** [AFA app design, nœud 1:466](https://www.figma.com/design/tgdTiQ87ORt9qE1ADcS5l9/?node-id=1-466).
- **Design system :** [fichier Figma](https://www.figma.com/design/0nyPJyWqsfgiuOHb2BlRfT/). Tokens façon shadcn, modes « Clair » et « Objet précieux ». Le verre est réservé à la barre d'onglets, au SOS et au panneau de la carte.
- **Carte contrat :** même dégradé bleu pour tous les types. Seul le motif guilloché change (Voyage : globe et arcs de vol ; Auto : arcs de compteur ; Santé : vagues). Pastille icône + mot pour le type.

## Index des écrans

Lien Figma : `https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=` + nœud.

### 1 · Accueil · v2 (planche `01-accueil-v2.png`)

| ID | Écran | Ce qu'il montre | Image | Figma |
|---|---|---|---|---|
| A01 | Accueil | État normal : « Bonjour, prénom », Nouveautés, Mes contrats (carrousel), Mes actions | `v2-A01-accueil.png` | [359-29](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=359-29) |
| A01 | Accueil · page entière | Le même écran, défilé jusqu'aux Nouveautés | `v2-A01-accueil-page-entiere.png` | [359-173](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=359-173) |
| A02 | Demande en cours | Bloc « En cours » en tête : dépannage, heure estimée, « Suivre ma demande » | `v2-A02-accueil-demande-en-cours.png` | [359-317](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=359-317) |
| A03 | Alerte | Toaster « Votre contrat Voyage expire dans 30 jours » | `v2-A03-accueil-alerte.png` | [359-476](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=359-476) |
| A04 | Un seul contrat | Pas de carrousel ni de « Tout voir » | `v2-A04-accueil-un-seul-contrat.png` | [359-632](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=359-632) |
| A05 | Trois contrats | Carrousel, « Contrat 1 sur 3 » | `v2-A05-accueil-trois-contrats.png` | [369-1488](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=369-1488) |
| E01 | Aucun contrat actif | État vide, « Ajouter un contrat » | `v2-E01-accueil-aucun-contrat-actif.png` | [359-747](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=359-747) |
| E05 | Hors ligne | Bandeau « Hors ligne · mis à jour à… », SOS toujours possible | `v2-E05-accueil-hors-ligne.png` | [359-825](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=359-825) |
| E05b | Hors ligne · défilé | Actions désactivées « Disponible avec le réseau » | `v2-E05b-accueil-hors-ligne-defile.png` | [370-1615](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=370-1615) |

### 2 · Contrats et Ajouter un contrat · v2 (planche `02-contrats-v2.png`)

| ID | Écran | Ce qu'il montre | Image | Figma |
|---|---|---|---|---|
| C01 | Liste des contrats | Onglet Contrats | `v2-C01-contrats-liste.png` | [362-792](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=362-792) |
| C02 | Détail · Aperçu | Onglets Aperçu · Garanties · Bénéficiaires · Documents | `v2-C02-detail-apercu.png` | [362-857](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=362-857) |
| C02b | Détail · Garanties | | `v2-C02b-detail-garanties.png` | [362-960](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=362-960) |
| C02c | Détail · Bénéficiaires | | `v2-C02c-detail-beneficiaires.png` | [362-1063](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=362-1063) |
| C02d | Détail · Documents | | `v2-C02d-detail-documents.png` | [362-1165](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=362-1165) |
| E02 | Contrat expiré | Détail d'un contrat expiré | `v2-E02-detail-contrat-expire.png` | [362-1271](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=362-1271) |
| C03 | Renouvellement | Comment renouveler | `v2-C03-renouvellement.png` | [362-1375](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=362-1375) |
| C04 | Ajouter un contrat | Rattacher un contrat existant par son numéro (pas de vente) | `v2-C04-ajouter-contrat.png` | [363-1221](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=363-1221) |
| C04a | Champ vide | Erreur de saisie | `v2-C04a-ajouter-champ-vide.png` | [372-1769](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=372-1769) |
| C04b | Introuvable | Numéro inconnu | `v2-C04b-ajouter-introuvable.png` | [363-1289](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=363-1289) |
| C04c | Déjà rattaché | | `v2-C04c-ajouter-deja-rattache.png` | [363-1366](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=363-1366) |
| C04d | Succès | Contrat ajouté | `v2-C04d-ajouter-succes.png` | [363-1426](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=363-1426) |
| C04e | Vérification | Chargement | `v2-C04e-ajouter-verification.png` | [372-1800](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=372-1800) |
| C04f | Hors ligne | | `v2-C04f-ajouter-hors-ligne.png` | [372-1834](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=372-1834) |
| C04g | Où trouver le numéro | Aide contextuelle | `v2-C04g-ou-trouver-numero.png` | [372-1880](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=372-1880) |

### 3 · SOS et liens SMS · v1 (planche `03-sos-liens-v1.png`)

| ID | Écran | Ce qu'il montre | Image | Figma |
|---|---|---|---|---|
| S01 | SOS ouvert | Appeler · Être rappelé · Chat | `v1-S01-sos-ouvert.png` | [39-727](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=39-727) |
| S02 | Après l'appel | | `v1-S02-apres-appel.png` | [39-806](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=39-806) |
| S03 | Être rappelé | Demande de rappel | `v1-S03-etre-rappele.png` | [39-856](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=39-856) |
| S03b | Rappel envoyé | Confirmation | `v1-S03b-rappel-envoye.png` | [50-1025](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=50-1025) |
| S03c | Envoi impossible | Échec réseau | `v1-S03c-envoi-impossible.png` | [50-1091](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=50-1091) |
| S04 | Chat SOS | | `v1-S04-chat-sos.png` | [39-908](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=39-908) |
| L01 | SMS reçu | Lien envoyé par AFA | `v1-L01-sms-recu.png` | [45-931](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=45-931) |
| L02 | Partager sa position | Page ouverte depuis le SMS | `v1-L02-partager-position.png` | [45-979](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=45-979) |
| L02b | Autorisation système | Demande de localisation | `v1-L02b-autorisation-systeme.png` | [45-1036](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=45-1036) |
| E09 | Position partagée | Confirmation | `v1-E09-position-partagee.png` | [80-827](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=80-827) |
| E03 | Position refusée | | `v1-E03-position-refusee.png` | [70-456](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=70-456) |
| E04 | Lien expiré | | `v1-E04-lien-expire.png` | [70-512](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=70-512) |
| E11 | SOS hors ligne | L'appel reste possible | `v1-E11-sos-hors-ligne.png` | [80-1202](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=80-1202) |

### 4 · Sinistres · déclarer (D01–D11) · v1 (planche `04-sinistres-v1-partie1.png`)

La déclaration se fait en chat guidé, en 7 étapes, avec « Recommencer » et « Appeler » toujours visibles.

| ID | Écran | Image | Figma |
|---|---|---|---|
| D01 | Onglet Sinistres | `v1-D01-onglet-sinistres.png` | [63-20](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=63-20) |
| D02 | Chat déclaration · accueil | `v1-D02-chat-declaration-accueil.png` | [63-146](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=63-146) |
| D03 | Où êtes-vous ? | `v1-D03-ou-etes-vous.png` | [63-226](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=63-226) |
| D04 | Votre identité | `v1-D04-votre-identite.png` | [63-312](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=63-312) |
| D05 | Pour qui ? | `v1-D05-pour-qui.png` | [63-400](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=63-400) |
| D06 | Que s'est-il passé ? | `v1-D06-que-sest-il-passe.png` | [64-354](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=64-354) |
| D07 | Quand ? | `v1-D07-quand.png` | [64-449](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=64-449) |
| D08 | Votre téléphone | `v1-D08-votre-telephone.png` | [64-535](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=64-535) |
| D09 | Déjà déclaré ? (doublons) | `v1-D09-deja-declare.png` | [64-621](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=64-621) |
| D10 | Récapitulatif | `v1-D10-recapitulatif.png` | [64-710](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=64-710) |
| D11 | Dossier créé | `v1-D11-dossier-cree.png` | [64-817](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=64-817) |

### 5 · Sinistres · cas limites et suivi (D12–D24) · v1 (planche `05-sinistres-v1-partie2.png`)

| ID | Écran | Image | Figma |
|---|---|---|---|
| D12 | Modifier une réponse | `v1-D12-modifier-une-reponse.png` | [65-735](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=65-735) |
| D13 | Recommencer (confirmation) | `v1-D13-recommencer-confirmation.png` | [65-821](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=65-821) |
| D14 | Cas peut-être non couvert | `v1-D14-cas-peut-etre-non-couvert.png` | [65-933](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=65-933) |
| D15 | Décès (ton adapté) | `v1-D15-deces-ton-adapte.png` | [65-1026](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=65-1026) |
| D15b | Décès non proposé pour soi-même | `v1-D15b-deces-non-propose-pour-soi.png` | [77-1487](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=77-1487) |
| D16 | Envoi impossible (hors ligne) | `v1-D16-envoi-impossible.png` | [65-1124](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=65-1124) |
| D17 | Retrouver par référence · trouvé | `v1-D17-retrouver-par-reference.png` | [66-1072](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=66-1072) |
| D18 | Référence introuvable | `v1-D18-reference-introuvable.png` | [66-1188](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=66-1188) |
| D19 | Dossier clos · remboursé | `v1-D19-dossier-clos-rembourse.png` | [66-1281](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=66-1281) |
| D19b | Dossier clos · refusé | `v1-D19b-dossier-clos-refuse.png` | [66-1432](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=66-1432) |
| D20 | Dossier en cours | `v1-D20-dossier-en-cours.png` | [77-1575](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=77-1575) |
| D20b | Dossier en cours · pièce demandée | `v1-D20b-dossier-en-cours-piece-demandee.png` | [77-1672](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=77-1672) |
| D21 | Déclarer avec un dossier en cours | `v1-D21-declarer-avec-dossier-en-cours.png` | [77-1772](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=77-1772) |
| D22 | Réponse libre ou vocale | `v1-D22-reponse-libre-ou-vocale.png` | [77-1832](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=77-1832) |
| D23 | Quitter en cours | `v1-D23-quitter-en-cours.png` | [77-1928](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=77-1928) |
| D24 | Reprendre un brouillon | `v1-D24-reprendre-un-brouillon.png` | [77-2032](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=77-2032) |

### 6 · États transverses · v1 (planche `06-etats-v1.png`)

| ID | Écran | Image | Figma |
|---|---|---|---|
| E06 | Rappel non répondu · notification | `v1-E06-rappel-non-repondu-notif.png` | [71-666](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=71-666) |
| E06b | Rappel non répondu · dans l'app | `v1-E06b-rappel-non-repondu-app.png` | [71-702](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=71-702) |
| E07 | Demande terminée | `v1-E07-demande-terminee.png` | [71-756](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=71-756) |
| E08 | Premier lancement | `v1-E08-premier-lancement.png` | [71-869](https://www.figma.com/design/zu5soLrhCl2QgFV1IIRdXM/?node-id=71-869) |

## Pas encore dessiné en v2

Emplacements vides sur la page 60. Les lots suivants : 2 SOS, 3 Déclarer, 4 Sinistres et suivi.

- SOS (lot 2) · Déclarer en chat (lot 3) · Historique des sinistres, Suivi T01 (lot 4)
- Nouveautés · Aide · Profil · Appel

## Questions ouvertes (ne pas trancher à la place du lead)

- **Carte contrat :** structure en 3 blocs proposée (identité et statut · couverture · référence + « Voir mon contrat »), en attente de validation. Liste des formules à confirmer (Voyage : Individuel, Famille, Convention ; Auto : à préciser ; Santé : à préciser).
- **Couleur d'erreur :** orange #C2410C ou rose #BE185D.
- **Police arabe :** IBM Plex Sans Arabic ou Noto Sans Arabic. L'app doit fonctionner de droite à gauche.
- **En-tête de l'accueil :** variante A ou B.
