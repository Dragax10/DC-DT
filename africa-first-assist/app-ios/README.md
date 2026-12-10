# AFA · app iOS (prototype SwiftUI)

Premier écran : **Accueil**, d'après le cadre Figma « A · Accueil · haut de page-chosen » (fichier « AFA app design », nœud 1:466).

## Ouvrir et lancer
1. Xcode 16 ou plus récent.
2. Ouvre `AFA.xcodeproj` (dans ce dossier).
3. En haut, choisis un simulateur iPhone 16 (ou 15), puis ⌘R.

Si Xcode refuse d'ouvrir le projet : crée un nouveau projet iOS « App » (SwiftUI) nommé AFA, supprime ses fichiers `ContentView.swift` et `AFAApp.swift`, puis glisse le dossier `AFA/` de ce dépôt dans le projet (« Copy items if needed », cible AFA cochée).

## Ce qui est construit
- En-tête « Bonjour, Sanaa » + pilule Nouveautés (diamant bleu).
- Carte contrat bleue holographique : fond et guillochis exportés de Figma, sceau holographique avec le logo AFA, **reflets qui suivent l'inclinaison du téléphone** (CoreMotion ; coupés si « Réduire les animations » est actif ; immobiles dans le simulateur). Copie du numéro avec retour haptique.
- « Mes actions » : Déclarer un dossier, Historique des sinistres, Ajouter un contrat.
- « Nouveautés » : carrousel horizontal aimanté.
- Barre flottante Accueil · Contrats · SOS · Sinistres · Aide (SF Symbols, icône pleine sur l'onglet actif, retour haptique).
- Bouton SOS en verre surélevé → feuille native : Appeler l'assistance (appel téléphonique, aucune donnée envoyée), Être rappelé, Écrire, rappel du n° de contrat.
- Polices Inter livrées dans l'app, tailles qui suivent Dynamic Type. Libellés VoiceOver.

## Natif iOS utilisé
SF Symbols, feuille avec crans (`presentationDetents`), matériau de verre (`ultraThinMaterial`), retours haptiques (`sensoryFeedback`), défilement aimanté (`scrollTargetBehavior`), CoreMotion, Dynamic Type, VoiceOver.

## À savoir
- Numéro du plateau : valeur fictive dans `Model/MockData.swift` (`AFAConfig.assistancePhone`), à remplacer par le vrai.
- Thème clair forcé pour l'instant.
- Fidèle à la maquette, y compris des textes sous 14 pt sur la carte (9, 11, 12, 13 pt) : à revoir avec le responsable du studio (standard AA du projet).
- Les autres onglets et les parcours Être rappelé / Écrire sont à construire.
