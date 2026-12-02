# Flows du 27/11 face aux wireframes validés

Date : 2 décembre 2026. Auteur : UI Design (studio).
Sources : Figma « AFA · Wireframes » (zu5soLrhCl2QgFV1IIRdXM), pages 10 (36:2), 11 (61:2), 12 (69:2). Flows F01–F07, app map et journeys J1–J5 (Miro et `studio/flows/2026-11-27-*.md`). Décisions du 27/11 au 01/12.
Flows à jour : `2026-12-02-user-flows-a-jour.md`.

Légende des écarts : **Changé** = existe encore, autrement. **Obsolète** = à retirer du discours. **Manque** = pas dessiné dans les wireframes.

## En bref : les 5 écarts qui comptent

| # | Avant (27/11) | Maintenant (wireframes validés) | Décision |
|---|---|---|---|
| 1 | Le SOS envoie identité, contrat et position ; l'app crée la demande | Le SOS ouvre un vrai appel (ou rappel, ou chat). L'app n'envoie rien ; le plateau ne sait pas qui appelle | 30/11 |
| 2 | Le SOS pose des questions (pour qui, quoi, danger, position, récap, doublon) | Plus de questions. Le plateau envoie un SMS avec 2 liens : position (L02) et suivi (A02) | 30/11 |
| 3 | F02 suit notre ordre (pour qui, quoi, sous-type, quand, où, récit, photos) | Ordre du chatbot Al Amana : où, identité, pour qui, quoi, quand, téléphone, doublon, récap, référence | 30/11 |
| 4 | Plusieurs demandes ou déclarations possibles, « C'est un autre sinistre » | Une seule demande et une seule déclaration à la fois (D21, D09) | 30/11, 01/12 |
| 5 | Onglets Accueil · Mes demandes · SOS · Mes contrats · Profil | Accueil · Contrats · [SOS] · Sinistres · Aide ; profil en haut ; diaporama de contrats ; alerte seulement si action ; bloc « En cours » | 30/11 |

## F01 · SOS

| | Détail |
|---|---|
| Changé | SOS = feuille S01 à 3 choix : Appeler (principal), Être rappelé (S03), Chat (S04). Ligne « En danger ? » en tête. Rappel du n° de contrat (Auto et Voyage). Après l'appel : S02 au conditionnel. Le suivi part du SMS (L01) et non d'une demande créée par l'app. Hors ligne : seul Appeler reste actif (E11). |
| Obsolète | « Connecté ? » et mode invité ; questions pour qui / quoi / danger ; position dans l'app ; récapitulatif avec Modifier ; contrôle de doublon ; envoi par SMS de secours ; « Demande reçue · référence » ; « l'agent a la demande sous les yeux » ; décès traité dans le SOS ; « Ne rien choisir, l'agent rappelle ». |
| Manque | Suite et fin du chat SOS (S04 montre la 1re question seulement). Ce que le chat transmet au plateau. SOS sans compte (E08 est un cadre réservé). Widget SOS sur l'écran verrouillé (plus mentionné). Confirmation après « Envoyer » sur E03 (repère tapé). |

## F02 · Déclarer un sinistre en chat

| | Détail |
|---|---|
| Changé | Ordre du chatbot (D03 à D11). Identité montrée et confirmée, non modifiable (D04 : « Ce n'est pas moi » → appeler). Téléphone prérempli (D08). Doublon 24 h avant le récap (D09), relancé après une modification de qui / quoi / quand (D12). Cas non couvert : avertissement, l'envoi n'est jamais bloqué (D14). Décès : mêmes étapes, ton sobre, Appeler et Être rappelé visibles (D15) ; pas proposé pour soi (D15b). Brouillon : quitter (D23), reprendre (D24). Réponse libre ou vocale reformulée (D22). SOS compact dans la barre du haut. |
| Obsolète | Sous-type d'événement ; « Voyage » comme événement ; récit texte ou vocal ; étape photos et documents ; « une personne prend le relais » au décès ; blocage si non couvert ; entrée « après un SOS pour compléter la demande » ; « C'est un autre sinistre » ; « Parler à quelqu'un » (remplacé par Appeler + SOS). |
| Manque | État d'envoi en cours (chargement) entre D10 et D11. Calendrier « Autre date » (D07). Refus de position en D03 dans le chat. Étape document : écartée, dépend d'AFA (US-26). |

## F03 · Suivre un dossier

| | Détail |
|---|---|
| Changé | Deux objets distincts : **demande d'assistance** (née d'un appel, suivie par le bloc « En cours » A02, puis « Terminé » E07) et **dossier sinistre** (D20, pièce demandée D20b, clos D19 / D19b). Arrivée estimée en heure fixe (« vers 23:15 »), carte en option, pas de carte dessinée. Recherche par référence unique pour les deux (D01, D17, D18). |
| Obsolète | Suivi ouvert depuis une demande créée par l'app ; « Écrire » fixé en bas (devenu « Écrire à votre chargé », proposition, D20) ; avis facultatif à la clôture ; Live Activity écran verrouillé (non repris). |
| Manque | **Écran de suivi détaillé d'une demande d'assistance** (étapes horodatées, temps restant, carte optionnelle) : A02 n'a qu'un bloc résumé, « Suivre » ne mène à rien de dessiné. Page web de suivi si l'app n'est pas installée. Timelines santé et décès (personne référente). Envoi d'une pièce (choix, envoi, succès, échec) après D20b. |

## F04 · Appeler ou être rappelé

| | Détail |
|---|---|
| Changé | Entrée unique par le SOS (S01). Rappel : numéro prérempli modifiable (S03), confirmation avec délai estimé (S03b), échec d'envoi (S03c), rappel non répondu (E06 notification, E06b dans l'app). Échec d'appel : « Je n'ai pas pu joindre l'assistance » ramène à S01 (S02). |
| Obsolète | L'app envoie identité et dossier ; choix d'un créneau ; résumé après l'échange avec lien vers le dossier. |
| Manque | Avertissement du coût d'appel à l'étranger (question AFA). |

## F05 · Historique des sinistres

| | Détail |
|---|---|
| Changé | Plus d'onglet « Mes demandes » : tout est dans l'onglet **Sinistres** (D01) : Déclarer, recherche par référence, En cours, Historique. Issue écrite en toutes lettres. Clos remboursé (D19) et refusé (D19b, raison + Appeler). |
| Obsolète | Filtres (type, année, personne, contrat) ; rouvrir un dossier ; avis ; conversation archivée. |
| Manque | Historique vide. Détail d'une demande d'assistance close (« Terminé »). Lecture d'un document PDF. |

## F06 · Mon contrat (référence Miro)

| | Détail |
|---|---|
| Changé | Onglet Contrats (C01) avec statut écrit ; un / trois contrats (C01b, C01c) ; détail lisible hors ligne (C02) ; renouvellement par le conseiller (C03) ; expiré en lecture seule (E02) ; aucun contrat actif (E01). Sur l'accueil : diaporama de cartes (A01, E10) et alerte seulement si action (A03). |
| Obsolète | « Demander cette aide » depuis une garantie vers le SOS ; Wallet. |
| Manque | Écrans « Mes bénéficiaires » et « Mon attestation » (liés depuis A01 et C02). |

## F07 · Notifications

| | Détail |
|---|---|
| Changé | Pas de centre de notifications pour l'instant : la dernière étape s'affiche dans le bloc « En cours » (A02). Notifications dessinées : rappel non répondu (E06), pièce demandée (citée en D20b). Après un décès : aucune notification commerciale ni personnelle (D15). |
| Obsolète | Centre de notifications ; Live Activity ; 4 niveaux de priorité (non dessinés, à garder comme règle). |
| Manque | Notifications d'étape (assistance et sinistre). Demande d'autorisation des notifications. Préférences dans le profil. |

## App map et journeys

| | Détail |
|---|---|
| App map | À refaire : onglets Accueil · Contrats · [SOS] · Sinistres · Aide ; profil par l'avatar ; entrée « lien SMS » (L01) ; pas d'entrée widget ni Live Activity. **Onglet Aide et écran Profil : rien de dessiné.** |
| J1 | « Appuie sur SOS : Véhicule, Panne » devient « appelle via SOS, reçoit le SMS, partage sa position (L02) ». « L'agent voit déjà son dossier » est obsolète. |
| J4 | « Un décès → appel direct, pas de chat » devient : déclaration dans le chat avec ton adapté (D15), Appeler et Être rappelé toujours visibles. |
| J5 | Devient le chemin standard du SOS : appel, SMS, suivi par lien, que l'app soit installée ou non. |
