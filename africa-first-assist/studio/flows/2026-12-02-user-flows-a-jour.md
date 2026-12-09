# User flows à jour · application bénéficiaires AFA

Date : 2 décembre 2026. Auteur : UI Design (studio). Pour la présentation aux parties prenantes du 02/12.
Remplacent F01–F07 du 27/11 (écarts : `2026-12-02-flows-vs-wireframes.md`).
Source unique : Figma « AFA · Wireframes » (zu5soLrhCl2QgFV1IIRdXM), pages validées 10 (36:2), 11 (61:2), 12 (69:2). Chaque étape donne le nom du cadre et son ID Figma.
Sur Miro : frame « User flows à jour · 02/12 », à droite des anciens flows (section « 03 · Flows de l'application »).

Conventions : **à dessiner** = étape nécessaire mais absente des wireframes. **Proposition** = dessiné, à confirmer avec AFA. Toutes les étapes en dehors de l'app (appel, SMS) sont signalées « hors app ».

## Règles communes
- Barre du bas : Accueil · Contrats · [SOS] · Sinistres · Aide. SOS sur tous les écrans ; dans le chat de déclaration, SOS compact en haut.
- Accueil : profil (avatar + nom) en haut, bloc « En cours » s'il y a une tâche, diaporama des cartes de contrat, alerte seulement si un contrat demande une action, « Autres actions ».
- Une seule demande d'assistance en cours, une seule déclaration en cours.
- Hors ligne : bandeau « Hors ligne · dernière mise à jour » (E05 · 71:450). L'appel marche toujours ; le reste attend le réseau.

---

## UF1 · SOS

But : obtenir de l'aide urgente par le canal le plus sûr, un appel. L'app n'envoie aucune donnée.

### Entrées
| Entrée | Cadre |
|---|---|
| Bouton SOS de la barre, depuis tout écran | A01 · 38:85, A02 · 38:228, A03 · 38:403, E10 · 80:1060 |
| SOS compact dans le chat de déclaration (réponses gardées) | D02 · 63:146 |
| SMS du plateau reçu pendant l'appel (hors app) | L01 · 45:931 |

### Étapes
| # | Étape | Cadre |
|---|---|---|
| 1 | Toucher SOS | barre du bas (composant, page 10) |
| 2 | Feuille SOS : « En danger ? » + Appeler · Être rappelé · Chat + rappel du n° de contrat | S01 · SOS ouvert · 39:727 |
| 3a | **Appeler** : appel téléphonique au plateau (hors app) | — |
| 3a' | Retour dans l'app : « Si votre appel a abouti, vous allez recevoir un SMS » | S02 · Après l'appel · 39:806 |
| 3b | **Être rappelé** : numéro prérempli, modifiable | S03 · Être rappelé · 39:856 |
| 3b' | Demande de rappel envoyée, délai estimé (proposition) | S03b · 50:1025 |
| 3c | **Chat** : assistant automatique, une question à la fois, Appeler en haut | S04 · Chat (SOS) · 39:908 |
| 3c' | Suite et fin du chat SOS | **à dessiner** |
| 4 | SMS avec lien de position et lien de suivi (hors app) | L01 · SMS reçu · 45:931 |
| 5 | Page « Partagez votre position » (web ou app : proposition) | L02 · 45:979 |
| 6 | Fenêtre d'autorisation du système | L02 état 2 · 45:1036 |
| 7 | Position envoyée | E09 · Position partagée · 80:827 |
| 8 | Lien de suivi → accueil avec bloc « En cours » | A02 · 38:228 |
| 9 | Suivi détaillé de la demande → UF3 | **à dessiner** (T01) |

### Points de décision
| Décision | Oui / choix | Non / autre |
|---|---|---|
| Réseau data ? | S01 complet | E11 · SOS hors ligne · 80:1202 : seul Appeler actif |
| Comment être aidé ? | Appeler → 3a · Être rappelé → 3b · Chat → 3c | Fermer → écran d'origine |
| Appel abouti ? (S02) | « J'ai compris » → attendre le SMS | « Je n'ai pas pu joindre l'assistance » → S01 |
| Demande de rappel partie ? | S03b | S03c · Envoi impossible · 50:1091 |
| Rappel décroché ? | Échange avec le plateau → SMS (L01) | E06 · notification · 71:666 → E06b · 71:702 |
| Position autorisée ? | E09 | E03 · Position refusée · 70:456 (ville, route, repère) |
| App installée ? (lien de suivi) | A02 | Page web de suivi : **à dessiner** (proposition, IT AFA) |
| Lien encore actif ? | L02 ou A02 | E04 · Lien expiré · 70:512 |

### États d'erreur, vides, hors ligne
- Hors ligne : E11 (feuille SOS, Appeler seul), E05 (accueil).
- Rappel non envoyé : S03c (numéro gardé, Appeler en premier).
- Rappel non répondu : E06, E06b.
- Position refusée : E03. Confirmation après « Envoyer » un repère : **à dessiner**.
- Lien expiré : E04.
- Sans compte : E08 · 71:869, cadre réservé (activation mise de côté) : **à dessiner**.
- Sans contrat actif : E01 · 70:253, le SOS reste disponible (proposition, question métier n° 12).

### Sorties
- Demande prise en charge → bloc « En cours » (A02) → UF3.
- Demande terminée → E07 · 71:756 → historique (D01).
- Fermer la feuille → écran d'origine.
- Depuis le chat de déclaration → retour au chat, réponses gardées.

---

## UF2 · Déclarer un sinistre

But : déclarer hors urgence, dans un chat qui suit l'ordre du chatbot Al Amana. Rien n'est envoyé avant « Confirmer et envoyer ».

### Entrées
| Entrée | Cadre |
|---|---|
| Accueil · Autres actions · « Déclarer un sinistre » | A01 · 38:85 |
| Onglet Sinistres · « Déclarer un sinistre » | D01 · 63:20 |

### Étapes
| # | Étape | Cadre |
|---|---|---|
| 1 | Accueil du chat (« Rien n'est envoyé avant votre confirmation ») | D02 · 63:146 |
| 2 | Étape 1/7 · Où êtes-vous ? | D03 · 63:226 |
| 3 | Étape 2/7 · Votre identité (montrée, à confirmer) | D04 · 63:312 |
| 4 | Étape 3/7 · Pour qui ? (bénéficiaires du contrat) | D05 · 63:400 |
| 5 | Étape 4/7 · Que s'est-il passé ? (Maladie, Accident, Hospitalisation, Décès) | D06 · 64:354 |
| 6 | Étape 5/7 · Quand ? (Aujourd'hui, Hier, Autre date) | D07 · 64:449 ; calendrier : **à dessiner** |
| 7 | Étape 6/7 · Votre téléphone (prérempli) | D08 · 64:535 |
| 8 | Vérification doublon | D09 · Déjà déclaré ? · 64:621 |
| 9 | Étape 7/7 · Récapitulatif, Modifier sur chaque ligne | D10 · 64:710 |
| 10 | Confirmer et envoyer → envoi en cours | **à dessiner** |
| 11 | Dossier créé : référence, SMS de confirmation | D11 · 64:817 |

### Points de décision
| Décision | Oui / choix | Non / autre |
|---|---|---|
| Dossier déjà en cours ? (une déclaration à la fois) | D21 · 77:1772 → « Voir mon dossier en cours » (D20) ou Appeler | Étape suivante |
| Brouillon existant ? | D24 · Reprendre un brouillon · 77:2032 | D02 |
| C'est bien vous ? (D04) | D05 | « Ce n'est pas moi » → appeler l'assistance (identité non modifiable) |
| Événement = Décès ? | D15 · Décès (ton adapté) · 65:1026 : mêmes étapes, Appeler et Être rappelé visibles | D07 |
| Déclaration pour soi-même ? (D06) | Décès non proposé : D15b · 77:1487 | Les 4 événements |
| Cas couvert ? | D07 | D14 · 65:933 : « Envoyer quand même » ou « Voir mon contrat » (jamais bloqué) |
| Doublon < 24 h ? | D09 : « Ouvrir ce dossier » → D20 ou Appeler | D10 |
| Modifier une réponse ? | D12 · 65:735 → si qui / quoi / quand : D09 à nouveau → D10 | Confirmer |
| Envoi réussi ? | D11 | D16 · Envoi impossible · 65:1124 (gardée, Réessayer, Appeler) |

### Actions disponibles à chaque étape
- Recommencer → confirmation D13 · 65:821 (rien n'a été envoyé).
- Quitter (croix) → D23 · 77:1928, brouillon gardé (durée : proposition).
- Réponse tapée ou vocale → D22 · 77:1832 (reformulation à confirmer).
- Appeler, et SOS compact → UF1.

### États d'erreur, vides, hors ligne
- Hors ligne à l'envoi : D16. Hors ligne pendant le chat (avant l'envoi) : **à dessiner**.
- Position refusée en D03 : **à dessiner** (réponses « Au Maroc / À l'étranger » restent possibles).
- Aucun bénéficiaire autre que soi : liste à un seul nom (non dessiné, faible risque).
- Étape document : écartée de la déclaration (US-26, dépend d'AFA).

### Sorties
- « Suivre mon dossier » (D11) → D20 → UF3.
- « Retour à l'accueil » (D11) → accueil avec bloc « En cours ».
- Doublon ou dossier en cours → D20.
- Quitter → brouillon, reprise par D24.
- Identité erronée, titulaire décédé, autre événement → appel à l'assistance.

---

## UF3 · Suivre son dossier

But : savoir où en est sa demande ou son dossier, quoi faire, et quand.
Deux objets : la **demande d'assistance** (née d'un appel SOS, références type 2026-11-0481) et le **dossier sinistre** (né d'une déclaration, références type SIN-…).

### Entrées
| Entrée | Cadre |
|---|---|
| Accueil · bloc « En cours » · Suivre | A02 · 38:228 |
| Lien de suivi du SMS | L01 · 45:931 → A02 |
| Onglet Sinistres · En cours · Suivre | D01 · 63:20 |
| Fin de déclaration · Suivre mon dossier | D11 · 64:817 |
| Doublon ou dossier en cours | D09 · 64:621, D21 · 77:1772 |
| Retrouver par référence | D01 → D17 · 66:1072 |
| Notification (pièce demandée, étape) | D20b · 77:1672 ; notifications d'étape : **à dessiner** |

### Étapes · demande d'assistance
| # | Étape | Cadre |
|---|---|---|
| 1 | Bloc « En cours » : statut, étape 2 sur 4, arrivée estimée vers 23:15, dernière notification | A02 · 38:228 |
| 2 | Suivi détaillé : étapes avec heures, temps restant, carte en option | **à dessiner** (T01) |
| 3 | Demande terminée (bloc « Terminé », 24 h) | E07 · 71:756 |
| 4 | Détail d'une demande close (« Terminé ») | **à dessiner** |

### Étapes · dossier sinistre
| # | Étape | Cadre |
|---|---|---|
| 1 | Dossier en cours : statut, étape actuelle, prochaine étape, délai, échanges avec le chargé | D20 · 77:1575 |
| 2 | Pièce demandée : quoi, pourquoi, comment | D20b · 77:1672 |
| 3 | Envoyer la pièce (choix photo/PDF, envoi, succès, échec) | **à dessiner** |
| 4 | Dossier clos · remboursé (montant, étapes, documents) | D19 · 66:1281 |
| 5 | Dossier clos · refusé (raison simple, Appeler, Voir mon contrat) | D19b · 66:1432 |

### Points de décision
| Décision | Oui / choix | Non / autre |
|---|---|---|
| Type de suivi ? | Demande d'assistance → A02 | Dossier sinistre → D20 |
| Référence trouvée ? | D17 → « Ouvrir le dossier » → D20 | D18 · 66:1188 : Appeler ou Voir mon historique |
| Pièce demandée ? | D20b → « Envoyer la pièce » (à dessiner) | D20 |
| « Je ne l'ai pas encore » (D20b) | Retour D20, pièce toujours demandée | — |
| Issue du dossier ? | Remboursé → D19 · Refusé → D19b | Terminé (assistance) → **à dessiner** |

### États d'erreur, vides, hors ligne
- Hors ligne : bandeau E05 ; statut affiché avec l'heure de dernière mise à jour.
- Lien de suivi expiré : E04 · 70:512.
- Référence introuvable : D18.
- Aucun dossier (historique vide) : **à dessiner**.
- Contrat expiré : les dossiers ouverts continuent (E02 · 70:354).
- Échec d'envoi d'une pièce : **à dessiner**.

### Sorties
- Appeler l'assistance ou SOS (tous les écrans) → UF1.
- Écrire à votre chargé (D20, proposition).
- Dossier clos → historique (D01) ; refus → Voir mon contrat (UF4).

---

## UF4 · Contrats (court)

| | Détail |
|---|---|
| Entrées | Onglet Contrats ; carte de contrat sur l'accueil (A01 · 38:85) ; alerte « 1 alerte » (A03 · 38:403) ; D14, D19b « Voir mon contrat ». |
| Étapes | C01 · Onglet Contrats · 69:48 → C02 · Détail du contrat · 69:160 (garanties, personnes couvertes, attestation) ; alerte → C03 · Renouvellement · 69:325 → Appeler mon conseiller. |
| Décisions | Nombre de contrats : un (C01b · 80:880, E10 · 80:1060), plusieurs (C01, C01c · 80:954). Contrat expiré ? → E02 · 70:354 (lecture seule). Contrat à renouveler ? → alerte A03 → C03. |
| États | Aucun contrat actif : E01 · 70:253. Hors ligne : C02 « lisible hors ligne, mis à jour le… ». |
| Manque | « Mes bénéficiaires » et « Mon attestation » (liés depuis A01 et C02) : **à dessiner**. |
| Sorties | Appeler mon conseiller (hors app) ; retour à l'accueil ; SOS. |

## UF5 · Aide

Non tracé : l'onglet Aide n'existe que dans la barre du bas. Aucun écran Aide n'est dessiné sur les pages 10 à 12. Contenu attendu (à cadrer avec le responsable) : numéros de l'assistance et des secours, questions fréquentes, contact du conseiller. **À dessiner** avant de tracer le flow. Même chose pour l'écran Profil (préférences de notifications, langue).

---

## Liste des écrans « à dessiner »

| # | Écran | Flow | Priorité |
|---|---|---|---|
| 1 | T01 · Suivi détaillé d'une demande d'assistance (étapes horodatées, temps restant, carte en option) | UF1, UF3 | Haute : cœur de la promesse du brief |
| 2 | Suite et fin du chat SOS (S04) | UF1 | Haute |
| 3 | Page web de suivi (app non installée) | UF1, UF3 | Haute, dépend de l'IT AFA |
| 4 | Envoi d'une pièce : choix, envoi, succès, échec | UF3 | Haute |
| 5 | Envoi en cours de la déclaration (entre D10 et D11) | UF2 | Moyenne |
| 6 | Détail d'une demande d'assistance close (« Terminé ») | UF3 | Moyenne |
| 7 | Historique vide (onglet Sinistres sans dossier) | UF3 | Moyenne |
| 8 | Notifications d'étape (assistance et sinistre) | UF3 | Moyenne |
| 9 | Confirmation après l'envoi d'un repère (E03) | UF1 | Moyenne |
| 10 | Hors ligne pendant le chat de déclaration ; position refusée en D03 | UF2 | Basse |
| 11 | Calendrier « Autre date » (D07) | UF2 | Basse |
| 12 | Mes bénéficiaires ; Mon attestation | UF4 | Moyenne |
| 13 | Onglet Aide ; écran Profil | UF5 | Moyenne |
| 14 | Premier lancement / non connecté (E08, réservé) | UF1 | Bloqué : activation mise de côté |

## Questions ouvertes (rappel, non tranchées ici)
- Comment une demande de rappel et le chat SOS arrivent au plateau, avec quel identifiant ?
- La page de position et le suivi sans app : web ou app ? Durée de validité des liens ?
- Étapes réelles d'une prestation et d'un sinistre, et qui les met à jour.
- Le SOS reste-t-il ouvert sans contrat actif ?
