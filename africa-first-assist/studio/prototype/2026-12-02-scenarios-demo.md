# Démo du prototype · scénarios · 02/12/2026

Figma « AFA · Wireframes », page « 30 · Prototype · scénarios (02/12) ». Ouvrir en mode présentation depuis le cadre « Démo · Application AFA ».
Pages 10, 11 et 12 : intactes (cadres dupliqués).

## Avant de commencer
- **Réglage à faire une fois (2 min)** : panneau Prototype de la page, appareil « iPhone 13 / 14 », modèle « Aucun » (sans cadre de téléphone). L'API Figma ne permet pas de le régler à notre place.
- **Touche R** : revenir au menu Démo. Flèche gauche : écran précédent.
- **Compte de démonstration** : Youssef Bennani, son épouse Salma, son fils Adam. Ce sont les données des wireframes validés. Chaque carte du menu porte un persona et son besoin ; les écrans montrent le même compte. À dire une fois au début.
- **« Proposition · à valider »** sur un écran : contenu à confirmer avec AFA (numéros, délais, textes de SMS). Le dire si on vous interroge.
- **« Bientôt disponible »** : écran conçu mais pas encore dessiné. Il garde l'appel et le retour : pas d'impasse.
- **Appels** : l'app ouvre le téléphone. Un écran d'appel du téléphone simule l'appel (« Raccrocher » revient).

---

## S1 · Youssef, panne de nuit sur l'autoroute
**Besoin** : obtenir de l'aide tout de suite, sous stress, de nuit (journey J1, persona Youssef 38 ans).

**Touches**
1. Menu Démo → carte **S1**. Accueil.
2. Bouton **SOS** (barre du bas) → la feuille SOS monte.
3. **Appeler l'assistance** → écran d'appel (il raccroche seul après 3 s, ou « Raccrocher »).
4. « Après l'appel » → **J'ai compris** → le SMS du plateau arrive (app Messages).
5. Toucher le **texte du SMS (lien de position)** → **Partager ma position** → fenêtre du système → **Autoriser** → « Position envoyée ».
6. **Suivre ma demande** → Accueil avec le bloc « En cours » : dépanneur en route, étape 2 sur 4, arrivée estimée vers 23:15.
7. Branche rappel : **SOS** → **Être rappelé** → numéro prérempli → **Confirmer** → « Demande de rappel envoyée ».
8. Variante : sur la fenêtre du système, **Ne pas autoriser** → saisir un repère (A3, sens Rabat, km 42).

**À dire**
- *Un geste pour l'aide* : SOS sur tous les écrans, l'appel en premier, parce que c'est le canal le plus sûr.
- *Les données du client à son service* : n° de contrat rappelé dans la feuille, numéro prérempli pour le rappel.
- *Suivi comme une livraison* : étape, heure estimée, dernière notification, dès l'accueil.

**Bientôt disponible** : suivi détaillé (T01, bouton « Suivre » du bloc En cours), fin du chat SOS (option « Chat »), envoi d'un repère.

---

## S2 · Imane déclare un sinistre en chat
**Besoin** : déclarer vite, en écrivant, sans formulaire (persona Imane 24 ans ; chatbot Al Amana).

**Touches**
1. Menu → carte **S2** → Accueil → **Déclarer un sinistre** (Autres actions).
2. **Commencer** → **À l'étranger** → **Oui, c'est moi** → **Salma Bennani (épouse)** → **Hospitalisation** → **Hier** → **Confirmer** (le numéro).
3. Récapitulatif : **Modifier** sur « Pour qui » → **Valider ma réponse** → l'app revérifie : un dossier existe déjà pour Salma (doublon) → flèche gauche deux fois pour revenir au récapitulatif.
4. **Confirmer et envoyer** → « Dossier créé » : référence SIN-2026-12-0137, SMS de confirmation.
5. Branche brouillon : à l'étape « Que s'est-il passé ? », **croix** en haut à gauche → **Quitter** → Accueil → **Déclarer un sinistre** → « Reprendre un brouillon », réponses gardées.

**À dire**
- *Guidée* : une question à la fois, « Étape 4 sur 7 », réponses en un toucher.
- *Les données du client à son service* : identité, bénéficiaires couverts et téléphone déjà connus ; elle confirme, elle ne tape pas.
- *Rien n'est perdu, rien ne part sans elle* : récapitulatif modifiable, brouillon gardé, SOS compact en haut à tout moment.

**Bientôt disponible** : calendrier « Autre date », modifier le numéro (D08). Choix : le contrôle de doublon se montre seulement s'il trouve un dossier, d'où son passage par « Modifier ».

---

## S3 · Fatima suit le dossier de son père
**Besoin** : savoir où en est le dossier d'un bénéficiaire hospitalisé, et quoi fournir (journey J2). À l'écran : le dossier de Salma, déclaré « pour un autre bénéficiaire ».

**Touches**
1. Menu → carte **S3** → Accueil → onglet **Sinistres**.
2. Bloc « En cours » → **Suivre** → Dossier SIN-2026-12-0129 : étape 2 sur 3, réponse estimée sous 48 h, message de Karima, chargée AFA.
3. Attendre 2 s : la **notification** « Une pièce est demandée » descend. La toucher → quoi, pourquoi, comment.
4. **Je ne l'ai pas encore** → retour au dossier. Retour → Sinistres.
5. Historique → **Hospitalisation · Remboursé** → dossier clos : 3 450 MAD versés, étapes datées, documents.
6. Branche refus : historique → **Maladie · Refusé** → raison en clair → **Voir mon contrat**.

**À dire**
- *Guidée* : statut, étape actuelle, prochaine étape et délai sur un seul écran.
- *Pas de demande floue* : la pièce demandée dit quoi, pourquoi, comment.
- *Pas d'impasse, même au refus* : raison simple, Appeler, Voir mon contrat.

**Bientôt disponible** : envoyer la pièce, écrire au chargé, détail d'une demande d'assistance close, ouvrir un PDF.

---

## S4 · Hassan, ses contrats et une alerte
**Besoin** : comprendre ce qui est couvert et ne pas laisser expirer un contrat, en parlant à quelqu'un (persona Hassan 62 ans).

**Touches**
1. Menu → carte **S4** → Accueil avec l'alerte : « Votre contrat Voyage expire dans 30 jours ».
2. **Renouveler mon contrat** → Renouvellement → **Appeler mon conseiller** (05 22 31 64 20) → Raccrocher.
3. **Voir le contrat** → onglet Contrats → **Assistance Auto** → garanties en clair, personnes couvertes, « lisible hors ligne ».

**À dire**
- *Les données du client à son service* : l'alerte n'apparaît que si un contrat demande une action.
- *Un toucher pour parler à quelqu'un* : le conseiller est à un bouton, pas de formulaire.
- *Zéro jargon* : « Ce qui est couvert », « Pas couvert : les réparations du véhicule ».

**Bientôt disponible** : Mes bénéficiaires, Mon attestation, Profil. Le ton « décès » (D15) n'est pas montré ici ; il est accessible dans S2 en choisissant « Décès ».

---

## S5 · Quand ça se passe mal
**Besoin** : ne jamais rester bloqué, même sans réseau ou avec un lien périmé (tous les personas).

**Touches** (depuis la carte S5 du menu, une pastille par cas ; touche R entre deux cas)
1. **Hors ligne** → bandeau « Hors ligne » → **OK, compris** → **SOS** → seule « Appeler l'assistance » est active (05 22 00 00 00, sans internet).
2. **Envoi impossible** → la déclaration est gardée → **Réessayer** (dossier créé) ou **Appeler l'assistance**.
3. **Lien expiré** → la demande est terminée → **Ouvrir l'application** ou **Appeler l'assistance**.
4. **Référence introuvable** → **Voir mon historique** ou **Appeler l'assistance**.

**À dire**
- *Pas d'impasse* : chaque erreur dit ce qui s'est passé et propose une suite.
- *L'appel marche toujours* : sans data, le SOS garde l'appel.
- *Rien n'est perdu* : réponses et numéro gardés.

**Bientôt disponible** : aucun écran dans ce parcours.
