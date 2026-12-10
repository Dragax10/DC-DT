# Benchmark Mobbin : direction visuelle (10/12/2026)

But : trouver un effet « waouh » pour les parties prenantes sans casser l'usage en situation de stress.
Base : écran choisi 1:466 et wireframes v2 (page 60).
Source : Mobbin, iOS. Chaque écran est cité avec son lien.

## 1. Accueil et carte contrat (A01, C01)

| Écran | Pourquoi je l'ai choisi | Ce qu'on prend pour AFA |
|---|---|---|
| [Revolut · carte Metal](https://mobbin.com/screens/b1afe9c8-0913-42de-9640-399ff2780232) | La carte est traitée comme un objet précieux : seule, centrée, éclairée sur fond sombre. | Notre carte holographique mérite ce traitement sur le détail contrat (C02). |
| [N26 · Metal, avantages](https://mobbin.com/screens/c24dadaf-7ad2-467e-ba3f-b09bc641ebf6) | En-tête sombre immersif avec la carte, puis une feuille blanche qui monte avec le contenu. | C'est exactement C02 : la carte en haut, les garanties dessous, en clair et lisible. |
| [Apple Wallet](https://mobbin.com/screens/95ad4a8d-a0f5-41d6-8d70-cdd67f0132f2) | Pile de cartes : on voit qu'il y en a plusieurs sans surcharger. | Plusieurs contrats (Sanaa, Youssef, Adam) en pile plutôt qu'en carrousel. |
| [Monzo · accueil](https://mobbin.com/screens/dcfce013-7268-4d85-b02e-914318f22c1f) | Fond en dégradé chaud et barre d'onglets en verre flottante. | Confirme notre bouton SOS en verre ; la barre peut suivre la même matière. |
| [Lemonade · Renters](https://mobbin.com/screens/be83c3a2-18cd-402f-9c7d-baf811aa452a) | Notre racine UI : statut « Active » avec pastille, liste « More actions ». | Le calme et la clarté. Limite : seul, ce n'est pas assez « waouh » pour nos parties prenantes. |
| [Lloyds · assurance](https://mobbin.com/screens/af2487c6-bd3d-4b5a-be66-ec016f603453) | « 1 policy » en gros et la date de renouvellement écrite en mots. | Leçon de contenu : l'échéance du contrat en clair, pas cachée. |

## 2. Garanties (C02)

| Écran | Pourquoi | Pour AFA |
|---|---|---|
| [Monzo · ce qui est couvert](https://mobbin.com/screens/1f96e6c7-9daa-48b5-a590-9666aa685c89) | Chaque garantie = une icône colorée + une phrase humaine (« si un arbre tombe sur votre toit… »). | Onglet Garanties : des exemples concrets plutôt que le jargon du contrat. |

## 3. Assistance en cours, ETA (A02)

| Écran | Pourquoi | Pour AFA |
|---|---|---|
| [Careem · arrivée](https://mobbin.com/screens/21e5b6e4-cb98-484e-b71c-c7bf7d9e2799) | « 9 minutes » en très gros, carte au-dessus, appel et WhatsApp côte à côte. | Le modèle de notre bloc ETA. WhatsApp est un vrai réflexe au Maroc. |
| [Glovo · suivi](https://mobbin.com/screens/c44f34d1-10c1-4228-98b3-71ebd2ad9645) | Un seul chiffre et une barre de progression continue, sans étapes. | Respecte notre règle « ETA seulement ». Glovo est un modèle mental déjà connu. |
| [Uber Eats · suivi](https://mobbin.com/screens/c6a30e0d-0980-429a-a7f5-dc6149b198b1) | Contre-exemple : barre découpée en étapes. | À éviter pour le dépannage (règle ETA seulement). |

## 4. SOS

| Écran | Pourquoi | Pour AFA |
|---|---|---|
| [Careem · centre sécurité](https://mobbin.com/screens/a62fd4a9-d424-4838-8ac9-ef2af81a4e5f) | Le rouge n'est que sur le bouton d'appel ; le reste est neutre. | Même discipline que notre règle « rouge #981222 = SOS seulement ». |
| [inDrive · SOS](https://mobbin.com/screens/3f075a2f-0493-4d53-a905-00549b8b2fa8) | Affiche l'adresse et le véhicule à lire à l'opérateur. | Dans notre feuille SOS : position + véhicule + n° de contrat, prêts à dicter. |
| [Lyft · aide d'urgence](https://mobbin.com/screens/9957b9d1-86d7-45c3-92fe-814a41e54553) | « Glisser pour obtenir de l'aide » évite les appels par erreur. | À débattre. Un glissement doit avoir une alternative à un tap (WCAG 2.5.1 et 2.5.7). |
| [Citizen · agent en direct](https://mobbin.com/screens/00a766e5-be42-4239-9362-80032d57c3b8) | Très « waouh » : carte sombre, agent en vidéo. | Inspiration lointaine, trop lourde pour la V1. |

## 5. Déclarer un sinistre (chat)

| Écran | Pourquoi | Pour AFA |
|---|---|---|
| [Lemonade · sinistre](https://mobbin.com/screens/c87ff7ed-0cf7-42da-acfb-a13673054ee0) | Une question par écran, gros boutons Oui / Non. | Notre racine pour le lot 3. |
| [CRED · concierge](https://mobbin.com/screens/8d0d0a4f-9a36-4f90-b72b-58bcc958c3c5) | Le même chat, en version sombre et premium, avec des réponses en puces. | Montre qu'un chat peut avoir l'air haut de gamme. |

## Trois directions possibles

- **A · « L'objet précieux » (recommandée).** Sombre et immersif seulement sur 3 moments forts : la carte (accueil, C02), l'ETA, le SOS. Tout le reste reste clair, façon Lemonade. Références : N26 Metal, Revolut, Careem. Prolonge directement 1:466.
- **B · « Lemonade pur ».** Clair partout, la chaleur vient des dégradés doux et des icônes. Références : Lemonade, Monzo. Sûr et très lisible, mais peu de « waouh ».
- **C · « Tout sombre premium ».** Toute l'app en sombre. Références : CRED, Citizen, Revolut. Effet maximal, mais lisibilité en plein soleil au bord de la route et contraste du bleu AFA sur fond foncé à surveiller.

Pourquoi A : l'effet « waouh » vient de quelques pics bien choisis, pas de chaque écran (règle peak-end, Kahneman). Les écrans de tâche restent calmes pour une personne stressée.
