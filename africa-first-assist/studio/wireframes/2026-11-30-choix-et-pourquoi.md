# Wireframes F01 à F03 · Nos choix et pourquoi

30 novembre 2026. Décidé par le studio, à la demande du responsable (« fais ce qui suit la logique du studio et écris tes pourquoi »). **À relire par le responsable avec les wireframes.** Chaque choix peut être annulé.
Sources : revue critique du 30/11 (reviews/2026-11-30-flows-journeys-storyboards.md), brief, standards, flows F01 à F07.

## 1. Les trois bloquants de la revue

### 1.1 Le SOS envoie une alerte dès le premier geste
- **Choix.** Dans l'app, un toucher sur SOS envoie tout de suite une alerte minimale au plateau : identité, contrat, position, heure. L'écran « Demande envoyée » s'affiche aussitôt. Les questions (pour qui, quoi, détails) viennent après, toutes facultatives, avec « Passer ».
- **Écran verrouillé.** Le widget demande un appui maintenu de 2 secondes, avec retour haptique, pour éviter les envois depuis la poche.
- **Annuler.** « Annuler ma demande » reste visible sur l'écran de suivi, avec une confirmation. Un agent est prévenu de l'annulation.
- **Pourquoi.** Le brief promet « un geste lance la demande ». Un SOS qui attend 5 écrans ne part pas si la personne abandonne ou perd le réseau. Une alerte envoyée par erreur coûte un appel à l'agent ; une alerte retardée peut coûter beaucoup plus. Pas de compte à rebours avant l'envoi (Apple Emergency SOS en a un), car un compte à rebours gêne les lecteurs d'écran (standards 3.6).
- **À valider avec AFA.** Le plateau peut-il recevoir une alerte sans détail ? (informatique, opérations)

### 1.2 Un canal sans voix : « Je ne peux pas téléphoner »
- **Choix.** Sur l'écran « Demande envoyée », dans la barre d'aide et dans le parcours décès, un lien « Je ne peux pas téléphoner » ouvre un échange écrit avec une personne (SMS ou chat). Dessiné en style « proposition ».
- **Pourquoi.** Nos standards exigent un canal sans voix (3.6). Aujourd'hui, tout contact humain passe par la voix : une personne sourde ne peut joindre personne. On le dessine pour qu'AFA voie le besoin, sans affirmer qu'il existe.
- **À valider avec AFA.** Existe-t-il un canal écrit tenu par une personne ? Sinon, lequel est possible ? (opérations)

### 1.3 Danger immédiat : appeler les secours d'abord, puis c'est fini
- **Choix.** La première question après l'alerte est « Quelqu'un est-il blessé ou en danger ? » (Oui / Non / Je ne sais pas). Oui ou Je ne sais pas : un seul écran avec le bouton d'appel des secours en premier et la phrase « AFA est prévenue ». Le parcours s'arrête là. Pour une panne sur route : un conseil de sécurité court (se mettre derrière la glissière, gilet).
- **Pourquoi.** Une personne en danger ne doit pas rester dans un formulaire (heuristique 5, standards 3.3). La journey J1 promet « sécurité d'abord ».
- **À valider avec AFA.** Les numéros d'urgence à afficher (Maroc, étranger) et qui alerte les secours. Les numéros sont écrits « à confirmer » dans les wireframes.

## 2. Autres constats de la revue appliqués dans les wireframes
- **Une sortie à chaque fin** (constat 4). Non couvert, dossier existant, décès, échec d'envoi : chaque écran a une action suivante. Les nouveaux essais s'arrêtent à 3, puis Appeler ou Être rappelé, brouillon gardé.
- **États manquants** (constat 5). Hors ligne avec « dernière mise à jour », lien expiré, prestataire en retard avec « Mon aide n'arrive pas », position refusée, à l'étranger, aucun événement couvert.
- **Propositions marquées comme telles** (constats 6 et 7). Écrire à un agent, l'agent qui voit le dossier, l'envoi par SMS, le tiers payant, le RIB : bordure en pointillés et étiquette « Proposition · à valider avec AFA ».
- **Temps restant accessible** (constat 8). On affiche une heure fixe, « Arrivée prévue vers 23:15 (environ 20 min) », pas un compteur qui tourne. Le lecteur d'écran n'annonce un changement que s'il dépasse 5 minutes (WCAG 4.1.3, 2.2.2).
- **Un seul mot** (constat 10). Le nom est « dossier » partout. « Déclarer un sinistre » reste le libellé du bouton, car c'est le mot que les clients et AFA connaissent (chatbot Al Amana). « Demande » ne sert qu'au verbe : « Envoyer ma demande ».

## 3. Le kit
- **Choix.** Nouveau fichier Figma « AFA · Wireframes » dans l'équipe IRIS. Une page « Kit » reprend les composants Figkit utiles avec les mêmes valeurs (gris, rayons, typo, tailles). Les composants manquants y sont ajoutés dans le même style et marqués « Nouveau ».
- **Pourquoi.** Les composants de Figkit sont locaux au fichier, pas publiés en bibliothèque : on ne peut pas les lier depuis un autre fichier. Travailler dans Figkit mélangerait le client et votre kit personnel. Le fichier client reste à côté des storyboards, dans IRIS. Si vous publiez Figkit plus tard, on pourra relier les composants.
- **Composants ajoutés.** Bouton SOS (gris foncé, pas de rouge en wireframe), bulles de chat et choix rapides, carte récapitulatif, suivi par étapes horodatées avec bloc « arrivée prévue », barre d'aide fixe (Appeler, Être rappelé, Je ne peux pas téléphoner), notification d'écran verrouillé, écran SMS, étiquette « Proposition ».
- **Taille.** 375 × 812, la taille de Figkit (iOS). Une version Android et l'arabe (droite à gauche) viendront après la réaction d'AFA.

## 4. La présentation aux parties prenantes
- **Une page par flow** (F01, F02, F03), avec des notes numérotées à côté des écrans : le pourquoi, pas seulement le quoi.
- **Une page « Screen flow »** : les écrans clés de gauche à droite, dans l'ordre de la journey J1, reliés par des flèches, avec les embranchements nommés. C'est la page à montrer.
- **Un prototype cliquable** sur le chemin principal : SOS → Demande envoyée → sécurité → compléments → suivi → arrivée → dossier clos.
- **Pourquoi.** Des directeurs comprennent mieux en touchant un parcours qu'en lisant un diagramme. Les notes répondent à « pourquoi c'est comme ça » sans que vous ayez à tout dire à l'oral.

## 5. Révision après les notes du responsable (30/11, notes Figma)

### 5.1 Le SOS, seule porte d'entrée de l'aide
- **Choix.** Un toucher sur SOS envoie l'alerte (identité, contrat, position, heure). L'écran S02 devient le carrefour : **Appeler maintenant**, **Être rappelé par AFA** (délai estimé), **Continuer par chat**. La barre d'aide à trois boutons est supprimée de tous les écrans. « Je ne peux pas téléphoner » disparaît : le chat est le canal sans voix.
- **Pourquoi.** Note du responsable : trois portes séparées dispersent l'aide. Une seule porte est plus simple à apprendre et à retrouver sous stress (heuristique 6, reconnaître plutôt que se souvenir). Le chat couvre le besoin des personnes sourdes ou malentendantes (standards 3.6).
- **Pendant l'attente.** Le chat reste ouvert pendant la prestation. Le suivi (F03) garde un accès « Chat » et un accès « Appeler », liés à la même demande.
- **Reste une question pour AFA.** Qui répond dans le chat : une personne, un bot, ou un bot puis une personne ? (métier, opérations)

### 5.2 Le chatbot Al Amana, source de vérité pour la déclaration
- **Choix.** Les questions de F02 suivent l'ordre du chatbot : position, identité, pour qui, événement, date, téléphone, contrôle des doublons, récapitulatif, référence, un chargé reprend l'échange (avec SMS).
- **Dans l'app.** L'identité et le téléphone sont déjà connus : ils sont affichés préremplis, à confirmer ou modifier, pas ressaisis (standards 3.2, on ne redemande pas ce qu'AFA sait).
- **Ce qui n'est pas dans le chatbot est marqué « Proposition »** : reprise d'un brouillon, « voici ce que nous savons », cas non couvert expliqué, récit libre, document, événements véhicule et voyage (périmètre « application complète » du brief). Modifier et Recommencer ne sont pas des propositions : c'est une décision du responsable (27/11).
- **Pourquoi.** Le métier connaît ce parcours et l'a déjà validé avec un partenaire. Partir de lui réduit le risque ; les écarts sont visibles et discutables un par un.

### 5.3 Une étape document, générique et facultative
- **Choix.** Une étape « Ajouter un document (facultatif) » dans le chat, avant le récapitulatif : Prendre une photo, Choisir un fichier, Plus tard. Générique, sans liste par événement. Marquée « Proposition ».
- **Pourquoi.** Le chatbot Al Amana ne demande aucun document (vérifié dans la démo) : rien à copier. Une étape générique montre l'intention sans inventer la liste des pièces, qui appartient à AFA. « Plus tard » évite de bloquer une déclaration urgente (Baymard, GOV.UK : dire pourquoi, accepter la photo, permettre de revenir).
- **Question pour AFA.** Quels documents pour quel événement, et à quel moment ?
