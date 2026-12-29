# Comment une vue arrive à l’écran

[Accueil](../README.md) · [Construction](construction.md) · [Mesures](mesures.md)

## 1. Calculer une image sur la console

Le 68000 lit la manette et met à jour position et angle. La rotation avance de quatre unités sur un tour de 256. Le rendu dispose donc de 64 orientations. Une grille de proximité limite les objets examinés. Les commandes de dessin sont stockées dans la RAM de travail. Un masque indique les colonnes ayant besoin d’une profondeur pour les objets et le tir.

Le moteur part du secteur courant. Chaque colonne maintient une fenêtre verticale visible. Une arête pleine la ferme. Une ouverture transmet la portion restante à son voisin. Une marche ou un linteau consomme seulement sa propre partie de la fenêtre. La traversée est bornée pour éviter une boucle dans la géométrie. Le banc compte les rayons qui n’aboutissent pas.

Les bornes en X des arêtes découpent des intervalles de colonnes ayant les mêmes candidats. Les colonnes voisines partagent les résultats géométriques quand les conditions le permettent. Le cas général conserve les divisions et les comparaisons de profondeur. L’ordre de visibilité n’est jamais importé depuis un film ou une liste de positions.

## 2. Sol, plafond et murs

Les composantes d’un rayon sont en Q12. Pour une distance verticale h et une ligne y, le facteur de projection entier est borné à 32767. L’origine de texture est ajoutée au moment du rendu. Chaque composante se replie sur 64 texels. Les tables contiennent des produits entiers de projection, sans couleur, index de tuile, position du joueur ou numéro d’image.

Trois cas réduisent les multiplications.

1. Les hauteurs fréquentes utilisent une table directe. Les hauteurs dont seule une partie est couverte vérifient la ligne de début et la borne exclusive de fin.
2. Les données compactes utilisent 33 orientations. Une réflexion échange les composantes et inverse le numéro de colonne. Les deux bits de correction par axe compensent l’arrondi de la représentation Q12. Les cases hors plage gardent le calcul général.
3. La R23 range quatre intervalles supplémentaires dans les espaces inutilisés des tables de permutation. Pour les orientations cardinales, permuter les composantes est exact. [axes.py](../axes.py) vérifie cette égalité pour les 320 combinaisons angle-colonne avant d’écrire les coefficients.

| Hauteur | Lignes, fin exclue |
|---:|---:|
| 127 | 0 à 20 |
| 73 | 62 à 84 |
| 9 | 44 à 68 |
| 103 | 0 à 30 |

Ces intervalles donnent 96 coefficients de deux octets par rayon canonique. Pour 160 rayons, ils occupent 30 720 octets. Chaque groupe de 512 octets garde ses 128 premiers octets de permutation. Deux suites de 192 octets tiennent dans les 384 octets restants. La capacité de la cartouche est inchangée.

Pour les murs, l’abscisse dans la texture dépend du point d’intersection réel. Le noyau choisit le pas vertical à partir de la profondeur. La copie cyclique des colonnes permet au 68000 d’avancer dans la texture en gardant les mêmes règles de répétition. Les murs proches, les intervalles partiels et les colonnes nécessitant la profondeur ont des chemins distincts.

## 3. Afficher 80 × 84 échantillons

La surface logique contient 80 colonnes et 84 lignes, dans une sortie de 320 × 224 pixels. La couche FIX affiche les compteurs. Le plan de jeu utilise deux pages de 80 bandes de sprites. Une bande comporte 14 entrées SCB1, avec six échantillons verticaux par entrée. Le programme prépare la page invisible avant de demander son affichage pendant l’interruption vidéo.

La ROM graphique contient un alphabet matériel générique de 2 Mio. Il est identique pour les deux contenus. Les motifs de base représentent les combinaisons d’intensités nécessaires au matériel. Le programme choisit le code et les attributs de palette en temps réel à partir des texels de la scène. L’alphabet ne contient aucune tuile de niveau prédessinée. Une paire dont les colonnes ne seront pas modifiées peut partir directement en VRAM. Les autres attendent le dessin des objets et de l’arme.

La palette source est réduite à seize familles de quatre intensités. Deux bandes voisines partagent des attributs de couleur. Le rendu conserve donc la silhouette et l’animation des ressources importées avec une définition et une palette propres au moteur. Il ne reproduit pas les 256 couleurs originales au pixel près.

## 4. Combats

Les six emplacements utilisent une phase locale. Les poses A à D représentent la marche. E et F accompagnent la phase de tir. Le format source est décodé colonne par colonne avec transparence. Les douze images résident dans les fins des deux premières banques commutables. Chaque source porte un numéro de banque, des dimensions et un point d’ancrage. Le moteur conserve le rectangle de combat distinct du rectangle de dessin. Les poses restent frontales et la phase d’attaque peut se jouer même quand la portée ou un obstacle empêche les dégâts.

Une attaque valide retire huit points dont trois au plus sont absorbés par l’armure. Le tir du joueur est instantané. Le moteur sélectionne une cible compatible avec le viseur et la profondeur. Deux impacts au pistolet ou un au fusil neutralisent une cible. Sans munitions, la portée tombe à 72 unités. Les adversaires patrouillent localement et n’attaquent que lorsqu’ils sont projetés. Il n’y a ni poursuite hors champ ni simulation complète des projectiles.

## 5. Repères pour modifier le moteur

| Zone | Rôle |
|---|---|
| 0x001000 à 0x005fff | Code et données fixes du programme |
| 0x006000 à 0x00c3ff | Noyaux spécialisés et pentes |
| 0x020000 | En-tête de niveau et paramètres |
| 0x020400 | Pointeurs des poses par acteur et phase |
| 0x021000 | Fiches des 88 secteurs réservés |
| 0x100208 | État du joueur |
| 0x100300 | Masque de profondeur |
| 0x102000 | Colonnes de couleur |
| 0x108800 | Profondeurs |
| 0x200000 à 0x2fffff | Fenêtre de ROM commutable |
| 0x3c0000 | Ports de VRAM |

Les valeurs chiffrées sont des adresses 68000, pas des offsets directs dans le fichier .neo. Le conteneur ajoute un en-tête de 4096 octets et les mots de programme sont stockés avec les octets permutés.
