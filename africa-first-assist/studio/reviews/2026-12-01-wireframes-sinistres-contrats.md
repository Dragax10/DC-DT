# Revue critique · Wireframes · Sinistres (page 11) et Contrats et états (page 12)

Date : 01/12/2026 · Relecteur : critique du studio · Fichier Figma « AFA · Wireframes » (zu5soLrhCl2QgFV1IIRdXM).
Écrans revus, avec leurs notes :
- Page 11 « Sinistres (01/12) » (61:2) : D01 à D19b (20 écrans).
- Page 12 « Contrats et états (01/12) » (69:2) : C01, C02, C03, E01 à E08, E06b (12 écrans).
Référence des composants : page 10 (36:2, validée). Pages 02 à 05 ignorées (obsolètes).
Sources : decisions.md (entrées du 30/11), research/2026-11-27-chatbot-whatsapp/analyse.md, standards.md (§3.2, §3.4, §3.5, §3.6, §3.7, §3.8, §4), reviews/2026-11-30-wireframes-v2-accueil-sos.md.

**Verdict : prêt après corrections.** Le parcours de déclaration est fidèle au chatbot et sûr. Mais il s'arrête sur un écran qui n'existe pas (le dossier en cours), et D14 fait refuser une prise en charge par l'assistant automatique. Corriger les deux bloquants avant AFA.

## Fidélité aux décisions et au chatbot

Conforme :
- **Ordre du chatbot** respecté : position (D03), identité (D04), pour qui (D05), événement (D06), date (D07), téléphone (D08), doublon (D09), récapitulatif (D10), référence et reprise par un chargé (D11).
- **Bénéficiaires seulement** : D05 propose la liste du contrat, sans saisie libre ni civilité.
- **Doublon** : D09 garde la règle des 24 h et ajoute le statut du dossier existant.
- **Récapitulatif avant envoi** avec « Modifier » sur chaque ligne (D10), puis référence et SMS (D11).
- **Pas d'étape document** dans la déclaration. Conforme à la consigne.
- **Décès** : mêmes étapes, ton sobre, « Appeler » et « Être rappelé » visibles (D15). Conforme à la décision du 30/11.
- **Jamais de redémarrage automatique** : D13 demande confirmation, D16 garde la déclaration, D18 garde la saisie.

Écarts :
- D14 refuse le cas avant envoi. Le chatbot ne refuse que hors du Maroc. Une règle métier est décidée par l'app (n° 2).
- D09 « C'est un autre sinistre » continue la déclaration. Le chatbot s'arrête. Bonne idée, mais pas marquée « Proposition » (n° 12).
- D06 ajoute « Véhicule » et « Voyage » à côté des 4 événements du chatbot. « Voyage » est un lieu, déjà demandé en D03 (n° 8).
- « Une seule demande à la fois » (décision 30/11) : D01 ne montre que la demande SOS en cours. Le dossier SIN-2026-11-0129, « En cours d'étude » en D09 et D17, n'apparaît nulle part sur D01 (n° 4).

## États manquants de la revue du 30/11 : où en est-on ?

| État demandé (revue 30/11, n° 9) | Couvert ? | Écran |
|---|---|---|
| (a) Premier lancement, non connecté | En partie : cadre réservé, SOS seul | E08 |
| (b) Aucun contrat | Oui | E01 |
| (c) Contrat expiré | Oui | E02 |
| (d) Position refusée | Oui | E03 |
| (e) Position partagée avec succès | **Non** | — |
| (f) Lien expiré ou demande close | Oui | E04 |
| (g) Pas de réseau | En partie : accueil oui, feuille SOS avec options grisées « à dessiner en UI » | E05 |
| (h) Rappel non répondu | Oui | E06, E06b |
| (i) Demande terminée | Oui | E07 |
| (j) Un seul contrat, trois ou plus, nom long | **Non** | — |

Autres points de la revue du 30/11 encore ouverts : rond SOS qui cache du contenu (n° 6), « dépanneur » sur la page de position (n° 12), étiquettes « Proposition » sur des éléments validés (n° 14), heures incohérentes (n° 15), références de demande proches des numéros de contrat (n° 11).

## Constats

Classés par sévérité. Heuristique de Nielsen (H1 à H10) ou critère WCAG nommés.

| # | Sévérité | Écran | Problème | Preuve | Correction |
|---|---|---|---|---|---|
| 1 | Bloquant | D11, D09, D17 → écran absent | Le dossier en cours n'est pas dessiné. « Suivre mon dossier » (D11), « Ouvrir ce dossier » (D09) et « Ouvrir le dossier » (D17) mènent à un écran qui n'existe pas. D19 et D19b ne montrent que des dossiers clos. « Un chargé va reprendre l'échange, ici ou par téléphone » reste une phrase : on ne voit ni la reprise, ni l'échange, ni le délai. C'est la promesse centrale du V1 (suivre son sinistre). H1 Visibilité de l'état ; standards §3.2 (« ce qui va se passer ensuite »). | D11 notes 1 et 2 ; aucun cadre « dossier en cours ». Notifications « Sinistre » de §3.4 (dossier reçu, document manquant) non dessinées. | Dessiner D20 « Dossier en cours » : statut écrit, étape, prochaine étape, délai annoncé (à fournir par AFA), fil avec le chargé, Appeler. Ajouter l'état « pièce demandée » et la notification qui y mène. |
| 2 | Bloquant | D14 | L'assistant automatique refuse la prise en charge avant l'envoi (« Ce cas n'est pas couvert par vos contrats »). C'est une décision métier, hors du périmètre du studio (décision 19/11). Elle contredit standards §3.1 (« une personne décide d'une prise en charge »). Elle contredit aussi D19b, où le même cas (frais médicaux au Maroc, contrat Voyage) est déclaré puis refusé par un gestionnaire. La personne ne peut pas déclarer un cas qu'elle croit couvert. H5 Prévention des erreurs ; H4 Cohérence. | D14 « Pourquoi ? » ; note D14-2 « règles de couverture : exemple » ; D19b « Pourquoi ce refus ? ». | Ne jamais bloquer l'envoi. Au mieux, un avertissement : « Ce cas ne semble pas couvert. Vous pouvez quand même l'envoyer : un gestionnaire décidera. » avec « Envoyer quand même ». Poser la question à AFA (IT, juridique). Marquer D14 « Proposition ». |
| 3 | Important | D18, D01, page 10 A01 | Deux références, une seule recherche. A01 (validé) dit « Retrouver un dossier · Avec la référence reçue par SMS ». Or le SMS du SOS donne une référence de demande (« 2026-11-0481 », E03, E04). D18 répond « Elle commence par SIN- » : la personne qui tape la référence de son SMS SOS tombe en erreur. Le format « SIN- … 4 chiffres » est affirmé à l'utilisateur alors que les notes disent « exemple ». H4 ; H9 Aider à corriger les erreurs. | A01 sous-titre ; D18 encadré ; E03 « Demande réf. 2026-11-0481 » ; D01 « Demande 2026-07-0312 ». | Accepter les deux types dans la même recherche, ou deux libellés distincts. Donner aux demandes un préfixe (ex. « DEM- »). Format à confirmer par AFA, et ne pas l'affirmer dans le texte d'erreur tant qu'il n'est pas confirmé. |
| 4 | Important | D01, accueil | Un dossier en cours d'étude n'a pas de place. D01 « En cours » ne montre que la demande de dépannage. SIN-2026-11-0129 (en étude, D09, D17) n'est ni dans « En cours » ni dans l'historique. La règle « une seule demande à la fois » vise-t-elle aussi les sinistres ? Si oui, D09 « C'est un autre sinistre » la contredit. H1 ; H4. | D01 ; D09 ; D17 ; décision 30/11 « une seule demande en cours ». | Faire trancher par le responsable : la règle vaut pour les demandes SOS seulement, ou aussi pour les dossiers. Puis ajouter à D01 une section « Dossiers en cours » (un état avec un dossier, un état avec plusieurs). |
| 5 | Important | D12 | « Vous modifiez une réponse. Les autres sont gardées. » Mais changer « Pour qui » ou « Que s'est-il passé » change le contrôle des doublons (D09) et la couverture. Le récapitulatif peut partir avec un contrôle faux. H5. | D12 bandeau et notes 1, 2. | Après une modification de « Pour qui », « Quoi » ou « Quand », refaire le contrôle de doublon avant de revenir au récapitulatif. L'écrire dans la note. |
| 6 | Important | D04 | « Modifier » l'identité dans une app connectée permet de déclarer au nom d'un autre (CIN différent). Le chatbot avait ce risque (analyse, scénario absent n° 8). La note D04-2 dit que « Modifier » ouvre une saisie libre. H5 ; standards §3.7. | D04 boutons « Confirmer / Modifier » ; note D04-2. | Remplacer « Modifier » par « Ce n'est pas moi » → Appeler l'assistance. Ou supprimer l'étape (l'app connaît la personne) et garder l'étape au seul canal WhatsApp. Question pour AFA. |
| 7 | Important | D05, D15 | Le cas le plus probable pour un décès n'est pas traité : le titulaire est décédé et un proche déclare (analyse, scénario absent n° 1). D05 propose « Moi, Youssef Bennani » puis D06 « Décès » : rien n'empêche « Moi + Décès ». Le compte est celui du titulaire : qui déclare après son décès ? Le bloc « Appeler / Être rappelé » n'apparaît qu'une fois dans le fil, alors que la note dit « à chaque étape ». H5 ; H2. | D05 choix ; D15 note 1 ; décision 30/11 « Décès ». | Ajouter l'état « Moi + Décès » (message sobre, renvoi vers un proche ou l'assistance). Poser la question à AFA. Garder « Être rappelé » dans la barre du haut pendant tout le parcours décès, pas seulement dans le fil. |
| 8 | Important | D06, page 10 A01, D01, D19b | Événements mélangés. D06 : Maladie, Accident ou blessure, Hospitalisation, Décès, puis « Véhicule » et « Voyage ». « Voyage » est un lieu, déjà demandé en D03. A01 annonce « Accident, santé, voyage, décès ». L'historique affiche « Frais médicaux » et « Dépannage », absents de la liste. La décision du 27/11 classe par événement et par lieu. H4 Cohérence ; H2. | D06 ; A01 ; D01 historique ; D19b titre. | Une seule liste d'événements, par produit, sans le lieu. Remplacer « Voyage » par les événements du contrat Voyage (à obtenir d'AFA). Aligner le sous-titre A01 et les titres d'historique. |
| 9 | Important | D02 à D15 | Le champ « Écrivez votre réponse » est visible à chaque étape, même quand il faut choisir. Rien ne dit ce qui se passe si la personne tape « ma mère », envoie un vocal ou une photo (analyse, scénario absent n° 4). Ni quitter en cours (« X ») ni reprendre plus tard (scénario absent n° 6) ne sont dessinés. D02 dit « Fermez ce chat et utilisez le SOS » sans dire si les réponses sont gardées. H3 Contrôle et liberté ; H9. | Champ « Saisie » sur D02–D15 ; D02 ligne d'info. | Dessiner : réponse libre non comprise (l'assistant reformule et repropose les choix, + Appeler) ; « X » en cours (« Votre déclaration est gardée 24 h ») ; reprise à l'ouverture. Ou masquer le champ quand seule une liste est possible. |
| 10 | Important | D02 à D16, C03, E06b | Pas de bouton SOS dans le chat de déclaration. La décision du 30/11 dit « SOS sur chaque écran (barre du bas) ». La page 10 ne retire la barre que dans le parcours SOS (S03, S04). Ici, D02 demande de fermer le chat. « Appeler » en haut couvre l'appel, mais pas « Être rappelé » ni le chat SOS. H3 ; H4. | D02 ligne « Une urgence en cours ? Fermez ce chat… » ; aucune barre du bas en D02–D16. | Soit garder le SOS (bouton compact dans la barre du haut), soit faire valider l'exception par le responsable et la noter dans decisions.md. |
| 11 | Important | Toute la page 11 et 12 | États encore absents : position partagée avec succès (e), un seul contrat / trois et plus / nom long (j), historique vide (D01 premier usage), chargement (recherche D17, envoi D10), calendrier « Autre date » et ses bornes (date future, avant le contrat), « À l'étranger » sur un contrat qui ne couvre que le Maroc, feuille SOS hors ligne avec options grisées. H1 ; standards §4 (« chaque écran avec ses états »). | Tableau « États manquants » ci-dessus ; note D07 « ouvre un calendrier » ; note E05-2 « à dessiner en UI ». | Dessiner au minimum : D20 (n° 1), historique vide, « Autre date », position partagée, feuille SOS hors ligne. Lister le reste dans status.md. |
| 12 | Important | D11, E06, E06b, E07, C03, E02, D09 | Des flux de données et des règles sont affirmés comme acquis : le chargé écrit « ici » dans l'app (D11) ; l'app connaît l'heure de l'appel manqué (E06 « appelé à 23:18 ») et l'heure d'intervention (E07 « intervenu à 23:20 ») ; « Le renouvellement ne se fait pas dans l'application » (C03, montré à l'utilisateur) ; « Les dossiers déjà ouverts continuent » (E02) ; continuation après doublon (D09). Ce sont des sujets IT, opérations ou métier (decisions 19/11 ; standards §2). | Textes des écrans cités ; aucune étiquette « Proposition » sur ces phrases. | Ajouter l'étiquette « À confirmer par AFA » sur chacun. Les reporter dans les questions ci-dessous. |
| 13 | Important | D01, D17, D19, D19b, C02, E05 | Contenu caché, encore. Le rond SOS couvre le bouton « Ouvrir le dossier » (D17), une ligne d'historique (D01), les documents (D19), les étapes (D19b), la liste des personnes (C02). En E05, la bulle « Sans internet… » couvre « Autres actions » et n'a pas de bouton pour la fermer. Revue du 30/11 n° 6 non appliquée. WCAG 2.4.11 Focus non masqué ; WCAG 1.4.13 Contenu au survol ou au focus (masquable) ; H8. | Captures des écrans cités ; notes « fin au-dessus du SOS » sans état défilé dessiné. | Marge basse du contenu = hauteur barre + dépassement du rond. Montrer un écran défilé jusqu'en bas. E05 : bulle avec « OK » ou bandeau intégré au lieu d'une bulle posée sur le contenu. |
| 14 | Mineur | D02–D16, D13 | Accessibilité non annotée dans le chat : liens « Modifier » et « Recommencer » de ~20 px de haut (cible ≥ 24 px WCAG 2.5.8, ≥ 44 pt §3.6) ; nouveaux messages à annoncer (WCAG 4.1.3) ; focus enfermé dans la modale D13 ; dans D13 l'action destructrice « Recommencer » est le bouton principal (H5) ; le « ? » du titre D13 passe seul à la ligne ; calendrier sans saisie clavier possible. | D04–D09 liens « Modifier » ; D13 modale ; aucune note d'accessibilité sur la page 11. | Une note d'accessibilité sous D02 et D13. « Continuer ma déclaration » en principal, « Recommencer » en secondaire. Zone tactile 44 × 44 autour des liens. Espace insécable avant « ? ». |
| 15 | Mineur | Toutes | Cohérence du scénario et des mots. Heures : barre d'état 22:41 partout, mais « mise à jour 22:58 » (E05), « 23:20 » (E07), dossier de D09 déclaré le 30/11 à 21:10, donc plus de 24 h avant le 01/12 22:41 : le doublon ne devrait pas se déclencher. « Étape 6 sur 7 » deux fois (D08, D09). Accueil de D02 et D03 différents (« Bonjour Youssef » répété). E03 dit encore « Le dépanneur a besoin… » (revue 30/11 n° 12). E05 garde « Proposition · à valider » sur « Autres actions », validé le 30/11 (revue n° 14). E01 dit « vos sinistres » au lieu de « vos dossiers ». La carte « En cours » de D01 n'est pas le composant de A02 (pas d'étape, pas de « Suivre »). E02 propose « Renouveler » sur VOY-2025 déjà remplacé par VOY-2026. H4 ; standards §3.5. | Écrans cités. | Fixer une heure de scénario. Dater le doublon D09 dans les 24 h. Réutiliser le composant « En cours » de A02. Retirer les étiquettes sur les éléments validés. « l'assistance » en E03. Pas de « Renouveler » sur un contrat déjà renouvelé. |

## Lecture par heuristique, par écran

- **D01** : H1 bon (statuts écrits). H4 carte « En cours » différente de A02 (n° 15). H1 dossier en étude absent (n° 4). H8 rond SOS (n° 13).
- **D02** : H1 très bon (« Rien n'est envoyé avant votre confirmation »). H3 SOS absent, « fermez ce chat » (n° 10).
- **D03** : H2 bon (pourquoi la position). H7 « Au Maroc » / « À l'étranger » évitent le blocage GPS. Branche « à l'étranger non couvert » absente (n° 11).
- **D04** : H6 bon (prérempli). H5 « Modifier » l'identité (n° 6).
- **D05** : H6 bon (liste des bénéficiaires). H5 « Moi + Décès » non géré (n° 7).
- **D06** : H4 liste mélangée (n° 8).
- **D07** : H5 bon (Aujourd'hui, Hier). Calendrier et bornes absents (n° 11).
- **D08** : H6 bon (numéro prérempli). Note 2 accepte 06, +212, 00212 : bien.
- **D09** : H1 bon (statut du dossier existant). H4 continuation non marquée (n° 12). Données hors 24 h (n° 15).
- **D10** : H3 et H5 très bons (récap avant envoi, « Modifier » par ligne). Ne dit pas quel contrat couvre le cas.
- **D11** : H1 référence claire. H1 aucun délai de reprise ; destination de « Suivre mon dossier » absente (n° 1).
- **D12** : H7 bon (retour direct au récap). H5 dépendances (n° 5).
- **D13** : H3 et H5 bons (confirmation, rien n'est parti). H5 bouton principal destructeur (n° 14).
- **D14** : H9 sorties claires, mais refus décidé par l'assistant (n° 2).
- **D15** : ton juste, pas de minuteur. H3 « Être rappelé » une seule fois (n° 7).
- **D16** : H1 et H9 très bons (rien n'est perdu, appel sans data).
- **D17** : H1 bon (prochaine étape écrite). H8 bouton caché (n° 13).
- **D18** : H9 bon (saisie gardée, deux sorties). H4 format SIN- affirmé (n° 3).
- **D19 / D19b** : H1 bon (issue en premier). D19b : pas de recours écrit au-delà d'« Appeler » (question AFA). Incohérent avec D14 (n° 2).
- **C01** : H1 bon (statuts écrits, expirés à part).
- **C02** : §3.8 bon (lisible hors ligne, date de mise à jour). H8 liste cachée (n° 13).
- **C03** : H1 bon (quand, quoi, à qui). Règle de renouvellement affirmée (n° 12). Même numéro d'exemple que l'assistance (05 22 00 00 00) : risque de confusion.
- **E01** : H1 bon. SOS sans contrat bien marqué « à confirmer ».
- **E02** : H1 bon (ce qui continue, ce qui s'arrête). Texte gris des garanties : contraste à vérifier (WCAG 1.4.3).
- **E03** : H3 bon (trois sorties). Texte Auto (n° 15).
- **E04** : H9 bon. Bien marqué « page web à confirmer ».
- **E05** : §3.8 bon. Bulle non fermable (n° 13).
- **E06 / E06b** : §3.4 bon (quoi, pourquoi, quoi faire). Donnée « appelé à 23:18 » à confirmer (n° 12).
- **E07** : H1 bon (Terminé + coche). Durée de 24 h bien marquée « Proposition ».
- **E08** : cadre honnête « À définir ». Sans compte, le SOS appelle directement, alors que S01 propose trois options : à expliquer dans la note.

## Ce qui marche (à garder)

1. **Fidélité au chatbot, sans ses défauts.** L'ordre, les bénéficiaires en liste, le doublon, le récapitulatif et la référence sont repris. Les 4 fins qui effaçaient tout (S2, S3, S7, S8) ont chacune une sortie : D13, D14, D16, D18. Aucune boucle sans issue, aucun minuteur.
2. **Récapitulatif avant envoi avec « Modifier » par ligne** (D10, D12). Il corrige le plus gros défaut du chatbot (scénario absent n° 2) et donne confiance (« Rien n'est envoyé avant votre confirmation », D02).
3. **Statuts toujours écrits, notes sourcées.** Remboursé, Refusé, Expiré, Terminé, Hors ligne : jamais la couleur seule (§3.6). Chaque note cite la décision, la story ou l'analyse. Les états de la page 12 couvrent 7 des 10 états demandés le 30/11.

## Nouvelles questions pour AFA

À poser, pas à trancher (standards §2).

**Métier**
1. L'app peut-elle dire qu'un cas n'est pas couvert avant l'envoi, ou toute déclaration doit-elle partir vers un gestionnaire ?
2. Si le titulaire est décédé ou hospitalisé, qui déclare ? Un bénéficiaire peut-il avoir son propre compte ?
3. Quelle liste d'événements pour les contrats Auto et Voyage ?
4. La règle « une seule demande à la fois » vaut-elle aussi pour les dossiers sinistres ?
5. Le renouvellement passe-t-il par un conseiller AFA, par l'agence du partenaire (ex. Al Amana), ou par l'app ?
6. Un dossier ouvert continue-t-il après l'expiration du contrat ?
7. Après un refus, quel recours la personne a-t-elle, et faut-il l'écrire dans l'app ?
8. Le doublon : même personne dans les 24 h, ou même personne et même événement ?

**Opérations**
9. Après la déclaration, sous quel délai un chargé reprend-il le dossier ? Par téléphone, par message dans l'app, ou les deux ?
10. Comment la personne envoie-t-elle une pièce demandée, puisque la déclaration n'a pas d'étape document ?

**IT**
11. La référence de demande (SOS) et la référence de dossier (sinistre) peuvent-elles être cherchées au même endroit ? Quels formats ?
12. L'app reçoit-elle l'heure d'un appel manqué du plateau et l'heure d'intervention du prestataire ?
13. Le montant remboursé et les documents du dossier sont-ils disponibles pour l'app ?

**Juridique**
14. Peut-on laisser la personne modifier l'identité (CIN, n° client) dans une app déjà connectée ?
15. Un refus de prise en charge peut-il être annoncé par un assistant automatique ?
