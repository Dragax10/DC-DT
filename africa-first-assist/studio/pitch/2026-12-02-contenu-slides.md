# Présentation parties prenantes · 02/12 · contenu des slides

**Statut :** brouillon. Seul le texte est rédigé, la mise en forme n'est pas commencée. À valider par le responsable.

**Public :** sponsor, PO, cheffe technique.

**Style :** présentation de conseil, inspirée de McKinsey et BCG, sans leurs logos ni leur charte.
- Chaque titre est une phrase qui dit la conclusion. Lus à la suite, les titres racontent toute l'histoire.
- En haut de chaque slide, un repère de partie indique où on en est. En bas, la source.
- Le visuel prouve le titre. Pas plus de 3 points par slide.

**Durée visée :** environ 30 minutes de présentation, plus 30 minutes d'atelier.

**Repères de partie :**
1. Intro
2. Pour qui
3. Benchmark
4. L'application
5. Atelier
6. Le style
7. La suite

---

## 1 · Intro

### S1 · Titre
- **Titre :** Application AFA · L'assistance dans la poche des bénéficiaires.
- **Sous-titre :** Point d'étape UX · 2 décembre 2026.
- **Bas de slide :** équipe, PO, cheffe technique, sponsor.

### S2 · Pourquoi on est là
- **Titre :** Aujourd'hui, être aidé par AFA passe par un appel, un long récit et une attente sans visibilité.
- **Visuel :** le parcours actuel en 4 étapes :
  1. Appeler le plateau.
  2. Dire qui on est, où on est et ce qui se passe.
  3. Attendre.
  4. Rappeler pour savoir où en est l'aide.
  
  Les 2 moments les plus durs sont mis en évidence : le début et l'attente.
- **Source :** brief.md ; journeys J1 à J5 (27/11).

### S3 · Le but de la séance
- **Titre :** Aujourd'hui, nous vous demandons trois choses.
- **Visuel :** 3 blocs numérotés.
  1. **Réagir aux wireframes.** Ont-ils la bonne structure et les bons parcours ?
  2. **Classer les fonctionnalités par impact.** Atelier de 30 minutes.
  3. **Choisir une direction visuelle,** entre deux.
- **Ligne de bas :** le déroulé, sous forme de repères.

---

## 2 · Pour qui

### S4 · Une communauté, deux contextes
- **Titre :** Nos bénéficiaires forment une seule communauté marocaine, au Maroc comme à l'étranger.
- **Visuel :** deux colonnes, Au Maroc et À l'étranger (MRE et voyageurs). Pour chacune : besoins, événements types, canal préféré.
- **Point ouvert :** aucune donnée AFA sur la part de MRE. On le présente comme une hypothèse.

### S5 · Personas
- **Titre :** Une même app doit servir Imane, 24 ans, comme Hassan, 62 ans.
- **Visuel :** 3 cartes persona, chacune avec portrait, âge, ville, contexte, canal préféré et ce qu'il ou elle exige.
  - **Imane, 24 ans :** écrit plutôt qu'elle n'appelle ; veut aller vite, par chat.
  - **Youssef, 38 ans :** utilise l'app sous stress ; veut un SOS immédiat et un suivi « comme une livraison ».
  - **Hassan, 62 ans :** lit surtout l'arabe, sa vue baisse ; veut un appel toujours visible.
- **Note de bas :** proto-personas, à vérifier en test.
- **Source :** personas.md.

### S6 · Android ou iPhone
- **Titre :** Proposition de titre, à reformuler selon les données : la majorité de nos utilisateurs sera sur Android, il faut concevoir pour les deux.
- **Visuel :** barre de répartition Android / iOS au Maroc.
- **À sourcer avant la séance :** données AFA si elles existent, sinon StatCounter Maroc (dernière période). **Aucun chiffre ne sera écrit sans source.**

---

## 3 · Benchmark

### S7 · Ce qu'on a étudié
- **Titre :** Nous avons étudié 6 apps de référence en assistance, sur 3 continents.
- **Visuel :** tableau avec, pour chaque app : pays, modèle et note App Store.

| App | Pays | Modèle | Note App Store |
|---|---|---|---|
| Assist America | États-Unis | B2B2C | 2,9 |
| International SOS | Monde | B2B2C | 4,6 |
| Allyz | États-Unis | B2C et B2B2C | 4,8 |
| AXA Cardmember | Amérique latine | B2B2C | 4,9 |
| ADAC | Allemagne | B2C | 4,9 |
| Green Flag | Royaume-Uni | B2C | 4,8 |

- **Note de bas :** aucune app d'assistance marocaine n'est publiée. Captures marketing officielles, à usage interne.

### S8 à S13 · Une slide par app
Même gabarit pour les 6 slides :
- 3 captures, chacune annotée d'un repère numéroté ;
- en face, trois blocs : **Ce qui marche**, **Limites**, **Pour AFA**.

| Slide | App | Titre | Ce qui marche | Limites | Pour AFA |
|---|---|---|---|---|---|
| S8 | ADAC | Demander un dépannage en 2 minutes, sans appel | Véhicule déjà enregistré ; lieu avec repères routiers (autoroute, sens, km) ; « l'aide est en route » avec temps d'attente ; canal écrit pour les personnes sourdes | Pas de bouton d'appel mis en avant | La référence du dépannage |
| S9 | Green Flag | La sécurité d'abord, puis un statut avec une heure | Questions guidées avec progression ; consignes de sécurité sur autoroute avant tout ; heure estimée puis confirmée, nom du technicien | Identité visuelle très marquée, à ne pas copier | Notre suivi en étapes avec temps restant |
| S10 | International SOS | Un gros bouton Appeler, rien d'autre | Écran d'appel épuré ; partage de position en un geste ; alertes par pays | L'urgence se perd dans les contenus | Notre SOS : un seul point d'entrée |
| S11 | Allyz | Contrats, puis sinistres, puis aide : une structure qu'on comprend tout de suite | Accueil clair ; fiche contrat lisible ; numéros d'urgence par pays ; attestation immédiate | L'assistance n'est pas toujours visible | Notre structure Accueil, Contrats, Sinistres |
| S12 | AXA Cardmember | Le partenaire en avant, l'assisteur en retrait | Entrée par la carte bancaire ; liste des garanties ; sinistres filtrés par statut avec un badge « documents incomplets » | Réservée à certaines banques | Les clients de nos partenaires ne connaissent pas toujours le nom AFA |
| S13 | Assist America | Un numéro de référence suffit pour accéder à l'app | Pas de compte à créer ; indicateur « couvert » ; 7 langues dont l'arabe et le français | Interface datée ; note faible | Une piste pour l'authentification (prochaine étape) |

### S14 · Synthèse : à garder, à laisser
- **Titre :** Nous gardons cinq bonnes pratiques et en écartons trois.
- **Visuel :** tableau à deux colonnes, sans le nom des apps en gros.

**À garder :**
1. Un seul bouton SOS, toujours visible.
2. La sécurité d'abord.
3. Un suivi avec des étapes et une heure.
4. Contrats, puis sinistres.
5. Tout ce qui est déjà connu est prérempli.

**À laisser :**
1. L'aide cachée dans un menu.
2. Les contenus qui noient l'urgence.
3. Copier l'identité visuelle des autres.

- **Ce qui nous différencie :** l'arabe et le français, Maroc et étranger, et les trois âges.

---

## 4 · L'application

### S15 · La structure
- **Titre :** Cinq onglets, et le SOS au centre de chaque écran.
- **Visuel :** schéma de la barre d'onglets : Accueil · Contrats · [SOS] · Sinistres · Aide. Une ligne par onglet sur son rôle.
- **Source :** croquis du responsable (30/11) ; wireframes/2026-11-30-structure-app.md.

### S16 · Le SOS
- **Titre :** Un bouton SOS ouvre trois façons d'être aidé : appeler, être rappelé, écrire.
- **Visuel :** 3 ou 4 wireframes de la page 10, de l'accueil au SOS, puis Appeler, puis le lien reçu par SMS.
- **Note :** l'app n'envoie aucune donnée. C'est le plateau qui envoie le lien de position et le lien de suivi.

### S17 · Déclarer et suivre
- **Titre :** On déclare en chat, en suivant l'ordre du chatbot actuel, puis on suit son dossier comme une livraison.
- **Visuel :** 4 wireframes de la page 11 : chat, récapitulatif, dossier en cours, pièce demandée.

### S18 · Ce qui reste à confirmer
- **Titre :** Six questions conditionnent la suite. Elles sont surtout techniques et opérationnelles.
- **Visuel :** liste courte tirée de brief.md (« Questions ouvertes pour AFA »), avec pour chacune la personne qui peut répondre. Exemples :
  - lier le compte au contrat ;
  - les données disponibles pour le rappel et le chat ;
  - les numéros internationaux ;
  - l'envoi de documents ;
  - les formats de référence.
- **Pour qui :** surtout la cheffe technique.

---

## 5 · Atelier

### S19 · Atelier
- **Titre :** 30 minutes pour classer les fonctionnalités par impact client et par effort technique.
- **Visuel :** la matrice impact / effort à 4 cases (vide) et le lien Miro.
- **À confirmer :** le nom de l'atelier (« ITSM » ?).

---

## 6 · Le style

### S20 · C'est quoi un stylescape
- **Titre :** Un stylescape fixe l'apparence avant de dessiner les écrans.
- **Visuel :** 3 points.
  1. Il montre des couleurs, des polices, une matière et quelques composants, pas des écrans.
  2. On réagit à du concret, pas à des mots.
  3. On le choisit, puis on le mélange si besoin.

### S21 · Halo
- **Titre :** Halo : du verre clair sur des bleus lumineux, calme et rassurant.
- **Visuel :** capture de la planche et lien Figma.

### S22 · Aube
- **Titre :** Aube : du bleu nuit à une lueur chaude, plus proche et plus humain.
- **Visuel :** capture de la planche et lien Figma.

---

## 7 · La suite

### S23 · Prochaines étapes
- **Titre :** Deux chantiers démarrent dès le choix du style.
- **Visuel :** deux colonnes avec un calendrier indicatif (à confirmer).
  1. **Authentification :** analyser la data existante, puis imaginer comment on se connecte à l'app.
  2. **UI design :** design des composants, puis test des composants, puis écrans.

### S24 · Décisions
- **Titre :** Ce que nous retenons aujourd'hui.
- **Visuel :** 3 cases à remplir en séance :
  1. retours sur les wireframes ;
  2. le top de la matrice d'impact ;
  3. la direction visuelle choisie.

---

## Points à régler avant la mise en forme
1. Les chiffres Android / iOS, avec leur source.
2. Le nom de l'atelier, et le lien Miro.
3. Les captures des stylescapes. Le proxy bloque le téléchargement des captures Figma : exporter de votre côté, ou ouvrir l'accès à figma.com.
4. Le format de la présentation : présentation sur claude.ai, PowerPoint ou Figma Slides.
