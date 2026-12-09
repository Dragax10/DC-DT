# Revue · Carte contrat « Assistance Auto · Bleu holographique »

Date : 08/12/2026 · Relecteur : Critic · Objet : Figma 288:8228 (363×190)
Sources : brief.md, personas.md, capture de la carte actuelle, cartes hôte Airbnb (référence).

**VERDICT : Pas prête.** La structure tient. Le traitement visuel bloque Hassan.

## 1. Ce qui marche (à garder)
- **Bon contenu, rien de trop.** Produit, numéro, début, fin, bénéficiaires, logo : c'est ce qu'on cherche sur une carte de contrat.
- **Nom du produit en titre (30 px Bold).** On reconnaît le contrat d'un coup d'œil (hiérarchie visuelle).
- **Dates et bénéficiaires regroupés dans un panneau.** La proximité dit « ce sont les détails du contrat » (Gestalt).
- **Bouton copier à côté du numéro.** Bonne idée pour Imane et Youssef (reconnaissance plutôt que rappel).

## 2. Problèmes, par gravité

| # | Gravité | Où | Problème | Principe / WCAG | Correction |
|---|---|---|---|---|---|
| 1 | Bloquant | Icône copier | Cible 16×16. Sous le minimum WCAG de 24×24 et loin du standard studio de 48 px. Hassan et Youssef sous stress la rateront. | Taille des cibles · **2.5.8** | Zone tactile 48×48 (l'icône peut rester à 20 px). Retour « Numéro copié » visible. Nom accessible « Copier le numéro de contrat ». |
| 2 | Bloquant | « CONTRAT N° » 9 px, libellés 11 px | Trop petit pour Hassan (vue qui baisse). Le 9 px en capitales espacées se lit encore moins bien. | Lisibilité · **1.4.4**, **1.4.12** | Libellés 14 px minimum, valeurs 16–20 px. Pas de capitales espacées pour un libellé. |
| 3 | Bloquant | Carte entière (hauteur fixe 190 px) | À 200 % de texte ou en arabe, le contenu déborde ou se coupe. | **1.4.4**, **1.4.10**, **1.4.12** | Hauteur qui s'adapte au contenu. Tester en arabe RTL et à 200 %. |
| 4 | Majeur | Bas droit (« Bénéficiaires 3 ») et zones du reflet | Le dégradé s'éclaircit vers ~#3B82E0 : blanc dessus ≈ 3,8:1. Sous le reflet, ≈ 3:1. Texte de 11–13 px : il faut 4,5:1. Le haut gauche (#153DA5) est bon, ≈ 9,4:1. | Contraste · **1.4.3** | Fond uni ou dégradé limité aux tons sombres, ou fond clair avec texte marine #1F4E80. Vérifier le pire point, pas la moyenne. |
| 5 | Majeur | Sceau holographique | Logo blanc sur fond irisé pâle ≈ 1,3:1. On ne lit pas « AFA ». Le logo est exempté de 1.4.3, mais la marque disparaît. | Signal/bruit · contraste | Logo AFA plein, à plat, couleur de marque. Garder la brillance, si on la garde, hors du logo. |
| 6 | Majeur | Guilloche, carte du monde en points, circuits, 6 lignes de micro-texte 3,2 px | Motifs de sécurité d'une carte physique. Sur écran, ils ne protègent rien et ajoutent du bruit derrière le texte. | Design esthétique et minimaliste · signal/bruit | Supprimer le micro-texte. Garder au plus un motif discret, très faible, hors des zones de texte (comme Airbnb). Masqués pour les lecteurs d'écran. |
| 7 | Majeur | Reflet bleu animé | Mouvement continu sans fonction. Gêne la lecture et certains utilisateurs. | **2.2.2** (s'il dure plus de 5 s), **2.3.3** (AAA, bonne pratique) | Pas d'animation en continu. Au plus un effet unique au chargement, coupé si « réduire les animations » est actif. |
| 8 | Majeur | « Date d'effet » | Jargon d'assurance. Hassan exige « zéro jargon ». | Correspondance avec le monde réel (heuristique 2) | « Début » (voir §5). |
| 9 | Majeur | Couleurs | #0D1B5D et #153DA5 ne sont pas les couleurs AFA (#006FB1, #1F4E80). | Cohérence et standards (heuristique 4) | Utiliser les tokens AFA. Signaler toute nouvelle couleur. |
| 10 | Mineur | Les 3 colonnes du panneau | Trois valeurs au même poids. L'œil ne sait pas laquelle compte. La date de fin, la plus utile, n'est pas mise en avant. | Hiérarchie visuelle · lecture en F | Voir §3. |
| 11 | Mineur | Numéro « AUTO-2026-0481 » 12 px | C'est l'info qu'on dicte au plateau au téléphone. Elle est petite et collée au libellé en capitales. | Lisibilité · reconnaissance plutôt que rappel | 16 px minimum, chiffres tabulaires. |
| 12 | Mineur | « Bénéficiaires 3 » | Le chiffre seul ne dit pas si le titulaire est compté. | Visibilité / clarté | Question AFA (§5). |
| 13 | Mineur | Dates « 01/03/2026 » | Format court, correct au Maroc, mais moins lisible à voix haute et en arabe. | Correspondance avec le monde réel | Tester « 1 mars 2026 » ; vérifier la largeur (§4). |

## 3. Ce que l'utilisateur cherche en premier
On ouvre cette carte pour une raison : **« Suis-je couvert, et lequel de mes contrats est-ce ? »** Puis, au téléphone : **« Quel est mon numéro ? »**

Ordre de lecture proposé, même information :
1. **Identité** : logo AFA + « Assistance Auto ».
2. **Validité** : date de fin en premier, puis date de début.
3. **Numéro de contrat** + copier : visible, gros, facile à dicter.
4. **Bénéficiaires** : en dernier.

Groupes : [logo + produit + numéro] = qui / quoi. [fin + début + bénéficiaires] = détails. En RTL, tout s'inverse en miroir ; les chiffres restent de gauche à droite.

## 4. Le modèle Airbnb appliqué
**À reprendre :**
- Deux blocs : identité à gauche, faits empilés à droite, séparés par des filets fins.
- Valeur grande, libellé petit. Un seul fait par ligne : ça se lit vite.
- Fond calme, coins arrondis, ombre douce, motif très léger. Le badge seul porte la couleur forte.

**À ne pas copier tel quel :**
- **L'avatar rond.** Un logo n'est pas une photo. Ne pas lui donner 40 % de la largeur. Le titre « Assistance Auto » est l'élément d'identité, pas le logo.
- **Valeur sans contexte.** « 756 » se comprend avec « Reviews » en dessous. Deux dates nues ne se distinguent pas : début ou fin ? Mettre le libellé **au-dessus** de la date, ou fusionner en une ligne « Jusqu'au 28/02/2027 ».
- **La colonne étroite.** Sur 363 px, moins les marges, la colonne droite fait ~140 px. « 28/02/2027 » en 20 px Semi Bold fait ~115 px : ça passe. « 28 février 2027 » ou la version arabe ne passe pas. Solution : les dates sur toute la largeur, sous le bloc identité, et seulement « Bénéficiaires » en colonne. Ou passer la carte en pleine largeur avec hauteur libre.
- **Le badge Superhost.** Pas d'équivalent ici, sauf un statut (question AFA).

## 5. Libellés en langage simple
| Actuel | Proposé |
|---|---|
| CONTRAT N° | N° de contrat |
| Date d'effet | Début |
| Date de fin | Fin (ou « Valable jusqu'au ») |
| Bénéficiaires | Bénéficiaires (garder) |

Questions ouvertes pour AFA (métier) :
- **Statut dérivé des dates** : peut-on afficher « Actif » / « Expire dans 12 jours » / « Expiré » ? Un contrat peut-il être suspendu ou résilié malgré des dates valides ? Si oui, les dates seules mentent.
- **Bénéficiaires** : le titulaire est-il compté dans « 3 » ? Le chiffre ouvre-t-il la liste ?
- **Format du numéro** : « AUTO-2026-0481 » est-il le numéro que le plateau demande au téléphone ?
- **Arabe** : quels libellés officiels pour Début, Fin et Bénéficiaires ?

Note : le statut serait une information nouvelle. La consigne est de garder la même information. À trancher par le responsable avant d'aller plus loin.
