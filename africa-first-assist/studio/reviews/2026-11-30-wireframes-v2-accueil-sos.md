# Revue critique · Wireframes v2 · Accueil et SOS (Figma page 10)

Date : 30/11/2026 · Relecteur : critique du studio · Fichier Figma « AFA · Wireframes », page 10 (36:2).
Écrans revus : A01 (38:85), L02 (45:979), L02 état 2 (45:1036), L01 (45:931), A02 (38:228), A03 (38:403), S01 (39:727), S02 (39:806), S03 (39:856), S04 (39:908), avec leurs notes.
Références : decisions.md (entrées du 30/11), wireframes/2026-11-30-structure-app.md, croquis du responsable, standards.md. Pages 02 à 05 ignorées (obsolètes).

**Verdict : prêt après corrections.**

La structure suit fidèlement le croquis et les décisions du 30/11. Mais le parcours SOS a deux trous de statut (après « Être rappelé », après l'appel) et plusieurs états manquent. À corriger ou à lister clairement avant la réunion AFA.

## Fidélité au croquis et aux décisions du 30/11

Conforme :
- Accueil : profil (avatar + nom) en haut, carte contrat avec diaporama (« Contrat 1 sur 2 », bouton « Voyage »), « Autres actions » en lignes avec chevron, SOS rond au centre de la barre. Conforme au croquis.
- A02 : bloc « En cours » en haut, contrat dessous. Conforme au croquis et à la décision du 30/11.
- A03 : alerte seulement quand le contrat doit être mis à jour, avec icône et texte. Conforme.
- SOS = appel ordinaire ; S01 ouvre Appeler / Être rappelé / Chat ; SMS avec deux liens (L01, S02) ; arrivée estimée sans carte (A02) ; une seule demande en cours (A02) ; « Déclarer un sinistre » hors SOS (A01). Rien ne contredit les décisions.
- Pas de barre du bas dans S03 et S04 : conforme à la validation.

Points de tension (détaillés dans le tableau) :
- S04 dit « Bonjour Youssef » et A02 affiche la demande dans le compte. L'app transmet donc une identité, au moins par le chat et par le lien de suivi. Ce n'est pas une contradiction avec « l'appel n'envoie rien », mais le mécanisme n'est écrit nulle part (n° 3).
- « Déclarer un sinistre » liste « panne » dans son sous-titre, alors qu'une panne relève du SOS (n° 8).

## Constats

Classés par sévérité. Heuristique de Nielsen (H1 à H10) ou critère WCAG nommés.

| # | Sévérité | Écran | Problème | Preuve | Correction proposée |
|---|---|---|---|---|---|
| 1 | Bloquant | S03 | Le parcours « Être rappelé » s'arrête sur « Confirmer ». Aucun écran ne dit que la demande est partie, dans quel délai le conseiller rappelle, ni quoi faire si personne ne rappelle. En urgence, la personne ne sait pas si l'aide arrive. H1 Visibilité de l'état du système ; standards §3.2 (« chaque action a une confirmation claire »). | S03 : seuls « Confirmer » et « Plutôt appeler maintenant ». Aucune suite dessinée ni annoncée en note. | Ajouter S03b « Demande de rappel envoyée » : numéro rappelé, délai estimé (à fournir par AFA), « Pas d'appel après X min ? Appeler maintenant ». Ajouter l'état d'échec d'envoi (réseau) avec « Appeler » en sortie. |
| 2 | Important | S02 | S02 affirme « Vous allez recevoir un SMS » dès le retour dans l'app. Or l'app ne sait pas si l'appel a abouti (occupé, coupé, pas de réseau, raccroché). Si l'appel a échoué, l'écran ment et la personne attend un SMS qui ne viendra pas. H1 ; H9 Aider à reconnaître et corriger les erreurs. | Note S02-1 : « l'app ne sait pas ce qui s'est dit ». Aucun état « appel non abouti ». | Formuler au conditionnel : « Si vous avez parlé à un conseiller, il vous envoie un SMS… ». Mettre en premier niveau « Je n'ai pas pu joindre l'assistance » → rappeler / être rappelé / chat. |
| 3 | Important | A02, S04, S03 | Le lien entre la demande et le compte n'est pas défini. A02 montre la demande dans le compte de Youssef, S04 l'accueille par son prénom, S03 envoie son numéro. Si la personne ouvre l'app sans toucher le lien SMS, voit-elle A02 ? Si le lien est ouvert sur le téléphone d'un proche ou dans un autre compte ? Standards §3.7 (« on montre ce qui est envoyé au plateau ») non appliqué à S03 et S04. H2 Correspondance avec le monde réel (modèle mental de l'utilisateur). | S01 note 1 : « l'app n'envoie aucune donnée ». S04 : « Bonjour Youssef ». A02 note 4 : arrivée par le lien. | Écrire la règle dans une note (ex. « le lien de suivi rattache la demande au compte connecté »). Dessiner l'accueil quand une demande existe mais que le lien n'a pas été ouvert. Sur S03 et S04, une ligne « Le plateau reçoit : votre nom, votre n° de téléphone, vos contrats ». Questions IT et juridique ci-dessous. |
| 4 | Important | S01 | Aucun numéro des secours (15, 19, 177 ; 112 à l'étranger) dans la feuille SOS. Ils n'apparaissent que dans S04, en bas, sous les choix rapides. Une personne en danger qui ouvre le SOS ne voit que l'assistance AFA. H5 Prévention des erreurs. La vérification de sécurité du 30/11 (première version) a disparu sans remplaçant. | S01 : trois options + aide-mémoire contrat. S04 : bloc « En danger ? » en dernière position. | Ajouter en haut de S01 une ligne fixe « En danger ? Appelez le 15 ou le 19 » (numéros à confirmer par AFA, adaptés au pays pour Voyage). Dans S04, remonter ce bloc avant la première question. |
| 5 | Important | S01, S03 | Contrat Voyage oublié : le numéro « 05 22 00 00 00 » et le champ « 06 61 23 45 67 » sont au format local. À l'étranger, l'appel exige +212 et le rappel un numéro étranger. Coût de l'appel en itinérance non traité. H2 ; standards §3.3 (« aucun réseau faible ne bloque la demande »). | S01 option Appeler ; S03 champ sans indicatif pays. | Numéro en format international (+212 5 22 …). Champ de S03 avec sélecteur d'indicatif. Mettre en avant « Être rappelé » quand la personne est à l'étranger (proposition à valider). |
| 6 | Important | A01, A02, A03 (barre du bas) | Le rond SOS dépasse de la barre et cache du contenu : « Mon attestation » (A01), le sous-titre « Avec la référence reçue par SMS » (A03), le bouton suivant du diaporama (A02). Un élément ciblé par le clavier ou le lecteur d'écran peut rester caché. WCAG 2.2 2.4.11 Focus non masqué (AA) ; H8 Esthétique et design minimaliste. | Captures A01, A02, A03 : zone sous le rond SOS. | Ajouter une marge basse au contenu défilant (hauteur de la barre + dépassement du rond, ~110 px). Montrer A01 défilé jusqu'en bas. |
| 7 | Important | Barre du bas, S01, S04 | Six noms pour la même chose : « SOS », « Urgence », « Besoin d'aide ? », « Appeler l'assistance », « Aide urgente · Chat », et l'onglet « Aide » à côté. « Aide » (questions fréquentes ?) et « Besoin d'aide ? » (SOS) se confondent. H4 Cohérence et standards. | Barre : « Urgence » sous SOS, onglet « Aide ». S01 titre « Besoin d'aide ? ». S04 titre « Aide urgente · Chat ». | Un seul mot pour le SOS : « Urgence » (titre S01 « Urgence : comment joindre l'assistance ? », S04 « Urgence · Chat »). Renommer l'onglet « Aide » selon son contenu (« Questions », « Infos utiles ») à décider avec le responsable. |
| 8 | Important | A01, A03 | « Déclarer un sinistre » a pour sous-titre « Accident, panne, santé, voyage, décès ». « Panne » relève du SOS (dépannage), pas de la déclaration. Une personne en panne risque d'entrer dans le mauvais parcours. Les événements du chatbot Al Amana sont : maladie, accident ou blessure, hospitalisation, décès. H2 ; H5. | Liste « Autres actions » ; décision 30/11 « Déclarer un sinistre est séparé du SOS ». | Sous-titre aligné sur le chatbot : « Maladie, accident, hospitalisation, décès ». Ajouter « Besoin d'un dépannage ? Utilisez Urgence » si le test montre la confusion. |
| 9 | Important | Toute la page | États manquants pour ces écrans : (a) premier lancement / non connecté : le SOS doit marcher sans compte (§3.3) ; (b) aucun contrat ; (c) contrat expiré (A03 ne montre que « expire dans 30 jours ») ; (d) position refusée (note L02b : « à dessiner ») ; (e) position partagée avec succès ; (f) lien expiré ou demande close (L02 et lien de suivi) ; (g) pas de réseau data : chat et rappel impossibles, appel GSM possible (§3.8) ; (h) rappel non répondu ; (i) demande terminée dans le bloc « En cours » ; (j) un seul contrat (pas de diaporama), trois contrats ou plus ; nom long. H1 ; H9 ; standards §4 (« chaque écran avec ses états »). | Aucun de ces états sur la page 10. | Dessiner au minimum (a), (d), (e), (f), (g), (h) avant AFA. Lister les autres comme « à dessiner » dans status.md. |
| 10 | Important | S01, S04 | L'option « Chat » dit « Un assistant vous répond tout de suite ». Elle ne dit pas que c'est une IA. On ne le découvre qu'en entrant (S04 : « Assistant automatique AFA »). Le chat sert aussi de canal sans voix (§3.6) : il faut dire qu'un humain peut prendre le relais, et comment. H2 ; H1. | S01 option 3 ; S04 ligne d'info. | S01 : « Assistant automatique, par écrit. Un conseiller prend le relais si besoin. » S04 : un bouton « Parler à un conseiller » dans le fil, pas seulement « Appeler ». |
| 11 | Mineur | A01, A02, L01, L02, S02 | Mots mélangés : « demande » (A02, SMS, L02), « dossier » (« Retrouver un dossier par sa référence » avec la référence du SMS d'assistance), « sinistre » (onglet, action). La décision du 30/11 visait un seul nom. La référence « 2026-11-0481 » ressemble au contrat « AUTO-2026-0481 » : au téléphone, les deux se confondent. H4 ; standards §3.5. | A01 « Retrouver un dossier » ; L01 « Réf. 2026-11-0481 » ; carte « AUTO-2026-0481 ». | Règle écrite : « demande » = assistance (SOS), « dossier » = sinistre déclaré. « Retrouver une demande ou un dossier ». Exemple de référence avec un préfixe distinct (ex. « D-…»), format à demander à AFA. |
| 12 | Mineur | L02, A02 | « Pour que le dépanneur vous trouve » : texte Auto sur une page de position commune à tous les contrats (Voyage, santé). Pas de signe de confiance pour une page ouverte depuis un SMS (risque de prise pour un hameçonnage). H2 ; standards §3.7. | L02 texte principal ; L02b fenêtre système. | « Pour que l'assistance vous trouve » ou texte adapté au type de demande. Rappeler la référence du SMS en haut (déjà dans l'encadré : la remonter) et le domaine officiel d'AFA. |
| 13 | Mineur | S01, S04 | Accessibilité de la feuille et du chat non annotée : ordre de lecture (titre, Appeler, Être rappelé, Chat, aide-mémoire, Fermer), focus enfermé dans la feuille, fond masqué au lecteur d'écran, fermeture par « Fermer » et geste Échap. Dans S04, nouveaux messages annoncés (région « live »). Choix rapides et lien « Appeler » de S04 : hauteur à vérifier ≥ 44 px. WCAG 2.4.3 Ordre du focus, 4.1.3 Messages d'état, 2.5.8 Taille de cible. | Aucune note d'accessibilité sur S01 et S04. Lien « Appeler » de S04 ≈ 24 px de texte. | Ajouter une note d'accessibilité sous S01 et S04. Zone tactile de 44 × 44 au minimum autour des liens texte. |
| 14 | Mineur | A01, A03, L02, S01, S04 | Étiquettes « Proposition · à valider » restées sur des éléments validés le 30/11 (les 4 « Autres actions »). AFA lira « non validé ». Les vraies dépendances AFA (page web ou app, texte SMS, numéros) n'ont pas une étiquette distincte. H4. | « Autres actions » validé dans decisions.md (30/11), étiquette toujours présente. | Deux étiquettes : « À confirmer par AFA » (IT, ops) et « Proposition du studio ». Retirer l'étiquette des éléments validés. |
| 15 | Mineur | Tous | Heures incohérentes : barre d'état 22:41 sur tous les écrans, SMS reçu à 22:46, notification 22:58 dans A02. Petits textes gris (aides, légendes, « Délai moyen, peut varier ») à environ 13 px : contraste et taille à vérifier en UI. A02 dit « Étape 2 sur 4 », la timeline des standards en compte 5 (§3.3). H4 ; WCAG 1.4.3. | A02, L01, S02, S03 captures. | Heures cohérentes dans le scénario (ex. 23:00 dans A02). Noter en UI : texte ≥ 14 px, gris ≥ 4,5:1. Fixer le nombre d'étapes avec AFA et aligner standards §3.3. |

## Lecture par heuristique (Nielsen), par écran

- **A01** : H6 Reconnaître plutôt que se souvenir (actions en clair avec sous-titres, bien). H8 rond SOS sur le contenu (n° 6). H2 « panne » dans la déclaration (n° 8).
- **A02** : H1 très bon (statut écrit, étape, heure d'arrivée, délai moyen). H4 étapes 4 contre 5 (n° 15). États de fin et de chargement absents (n° 9).
- **A03** : H1 et H9 bons (quoi, quand, action). État « expiré » absent (n° 9).
- **L01** : H2 bon (vraie app Messages, deux liens nommés). Confiance dans un SMS à liens : question AFA.
- **L02 / L02b** : H1 bon (ce qui est envoyé, pourquoi). H3 Contrôle et liberté : « Appeler l'assistance » en sortie, bien. Succès et refus absents (n° 9). Texte Auto (n° 12).
- **S01** : H3 bon (« Fermer », trois options claires, « Appeler » en premier). H5 secours absents (n° 4). H6 aide-mémoire contrat utile, mais il disparaît pendant l'appel (l'écran d'appel le couvre) : à garder en tête pour la question « comment le plateau identifie la personne ».
- **S02** : H1 faux positif si l'appel a échoué (n° 2). H4 « Rappeler l'assistance » se confond avec « Être rappelé » : préférer « Pas de SMS ? Appeler à nouveau ».
- **S03** : H1 pas de confirmation (n° 1). H3 bon (« Plutôt appeler maintenant »). H5 champ prérempli, bien.
- **S04** : H6 choix rapides, bien. H4 catégories qui mélangent nature et lieu (« Problème en voyage » contre « Panne ou accident ») et ne suivent pas les événements du chatbot. H5 secours en bas (n° 4). H10 Aide : pas de « Parler à un conseiller » (n° 10).

## Ce qui marche bien (à garder)

1. **Fidélité et honnêteté.** Les écrans suivent le croquis et chaque décision du 30/11. Chaque note cite sa source (décision, story, standard). Ce qui dépend d'AFA est marqué au lieu d'être inventé.
2. **Statut sans carte ni compte à rebours.** A02 dit « Dépanneur en route · Étape 2 sur 4 · Arrivée estimée vers 23:15 · Délai moyen, peut varier ». Lisible, honnête, compatible lecteur d'écran (§3.6), statut écrit et pas seulement en couleur.
3. **Sorties humaines partout.** « Appeler l'assistance » sur L02, « Plutôt appeler maintenant » sur S03, « Appeler » fixe en haut de S04, « Pas de SMS ? » sur S02. Personne ne reste coincé dans un écran.

## Nouvelles questions pour AFA

À poser, pas à trancher (standards §2).

**IT**
1. Comment le lien de suivi rattache-t-il la demande au compte de l'app ? Que se passe-t-il si le lien est ouvert dans un autre compte, sur un autre téléphone, ou transféré ?
2. Combien de temps les liens (position, suivi) restent-ils valides ? Que voit-on après la clôture ?
3. Le chat SOS transmet-il au plateau le nom, le téléphone et les contrats ? Le plateau voit-il la conversation ?
4. La position est-elle envoyée une fois, ou suivie jusqu'à l'arrivée du prestataire ?

**Opérations**
5. Le plateau traite-t-il les urgences vitales, ou renvoie-t-il vers le 15, le 19, le 177 ? Quels numéros afficher, au Maroc et à l'étranger ?
6. Quel numéro appeler depuis l'étranger ? L'appel est-il gratuit ? Le plateau rappelle-t-il un numéro étranger ?
7. Délai cible pour un rappel ? Que fait le plateau si la personne ne décroche pas (nouvel essai, SMS) ?
8. Combien d'étapes dans le suivi (4 dessinées, 5 dans nos standards) et quels noms ?
9. Format de la référence de demande : peut-on la distinguer du numéro de contrat ?

**Juridique**
10. Que peut montrer une page de suivi ouverte sans connexion (loi 09-08) ?
11. Faut-il dire explicitement que le chat est une IA, et à quel moment ?

**Métier**
12. Que montre l'accueil à une personne sans contrat ou avec un contrat expiré ? Peut-elle utiliser le SOS ?
13. Nom de l'expéditeur des SMS et domaine des liens, pour que les clients leur fassent confiance.
