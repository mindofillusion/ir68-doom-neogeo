# Moteur de rendu Neo Geo

[Accueil](../README.md) · [Construction](construction.md) · [Mesures](mesures.md)

| Composant | Rôle |
|---|---|
| [Rust et IR68](../src/view.rs) | Entrées, déplacements, collisions, objets, combats |
| [Motorola 68000 à 12 MHz](../src/ratio.s) | Visibilité, projection, textures et composition des bandes |
| [Sprites Neo Geo](../src/startup.s) | 80 bandes de 4 pixels, deux pages vidéo |
| Couche FIX | Compteurs et messages |
| [Z80](../src/effects.asm) | Bruitages |

## Pourquoi 80 bandes ?

Les premiers tests portaient sur le dessin des colonnes de [Doom8088ST de Frenkel Smeijers](https://github.com/FrenkelS/Doom8088ST/tree/1b359d393c3cb51251e36e817ea349c0b7f33630). Sur une mire de 60 × 130 avec deux textures, le coût des colonnes est passé de 744 900 à 448 260 cycles en regroupant les opérations et en utilisant la retenue pour avancer dans la texture.

Sur Neo Geo, attribuer un sprite à chaque morceau de mur pose un problème dans les pièces chargées. Sur 367 vues d’essai, **149 auraient dépassé la limite de 96 sprites par ligne**. La pire en aurait demandé 149 sur une seule ligne. Cette estimation arrondit les longueurs au multiple de 16 pixels supérieur sans réduction verticale.

Le moteur découpe les 320 pixels de l’écran en 80 bandes fixes. Une seule bande peut contenir le plafond, le linteau d’une porte, le mur de la pièce suivante et le sol aux pieds du joueur. Le nombre de bandes reste le même dans le plus étroit des couloirs et dans la salle la plus chargée.

## Parcours des secteurs

Après avoir lu la manette, le moteur met à jour la position et l’angle du joueur. Un tour vaut 256 unités et la rotation avance par pas de quatre, soit 64 orientations. Une grille permet d’écarter les objets éloignés. Le moteur garde les commandes de dessin en RAM et marque les colonnes dont il faudra connaître la profondeur pour dessiner un objet ou vérifier un tir.

Au départ, toute la hauteur d’une colonne est visible. Un mur plein arrête le rayon. Devant une porte, le moteur dessine le linteau et la marche, puis poursuit le calcul dans le secteur voisin, uniquement dans l’ouverture restante. On appelle cette ouverture un *portail*. Une limite de traversée évite de tourner en rond. La sonde compte les rayons qui n’aboutissent pas.

Les extrémités des arêtes projetées à l’écran délimitent des groupes de colonnes qui voient les mêmes arêtes candidates. Le moteur partage les calculs géométriques tant que c’est possible. Quand deux colonnes demandent des traitements différents, il reprend les divisions et les comparaisons de profondeur pour chacune.

## Échantillonnage des textures

Pour un mur, le point d’intersection donne la colonne à lire dans la texture. La profondeur donne le pas vertical. Une copie cyclique des colonnes facilite la répétition du motif. Le 68000 traite séparément les murs proches, les portions de colonne et les cas où il faut conserver la profondeur.

Pour le sol et le plafond, le calcul dépend de la hauteur par rapport au regard et de la ligne à dessiner. Les composantes du rayon ont 12 bits de fraction (Q12). Le facteur de projection entier est plafonné à 32 767. Le moteur ajoute l’origine de la texture pendant le rendu et ramène chaque coordonnée dans une période de 64 texels.

Les produits de projection peuvent être calculés à l’avance, indépendamment de la position du joueur. Le 68000 calcule les vues et compose les tuiles du niveau pendant la partie. Les tables ne contiennent ni couleurs, ni indices de tuiles, ni images de la partie.

- Pour les hauteurs fréquentes, une lecture directe remplace la multiplication. Quand la table ne couvre qu’une partie des lignes, le moteur vérifie les bornes avant de lire.
- Pour tenir en mémoire, certaines tables ne gardent que 33 orientations. Une réflexion échange les composantes et inverse le numéro de colonne. Deux bits de correction par axe compensent l’arrondi en Q12. En dehors des plages couvertes, le moteur refait le calcul complet.
- Dans les quatre directions cardinales, on peut échanger les composantes sans erreur. [axes.py](../axes.py) vérifie les 320 couples angle-colonne avant d’écrire les coefficients. La R23 profite de cette propriété pour loger quatre plages supplémentaires dans les tables de permutation.

| Hauteur | Lignes, fin exclue |
|---:|---:|
| 127 | 0 à 20 |
| 73 | 62 à 84 |
| 9 | 44 à 68 |
| 103 | 0 à 30 |

Les quatre plages représentent 96 coefficients de deux octets par rayon de référence, soit 30 720 octets pour 160 rayons. Sur chaque bloc de 512 octets, les permutations n’en occupaient que 128. Les 384 octets libres accueillent exactement deux séries de 192 octets. On conserve ainsi la même taille de cartouche.

## Affichage et palettes

Le moteur calcule **80 × 84 échantillons** pour une sortie de 320 × 224 pixels. Les compteurs occupent la couche FIX. Deux pages de 80 bandes de sprites se relaient pour la scène. Chaque bande contient 14 entrées SCB1 de six échantillons verticaux chacune. Pendant que la console affiche une page, le processeur prépare l’autre et demande le changement de page à l’interruption vidéo.

Galerie 68 et E1M1 utilisent les mêmes 2 Mio de motifs graphiques. Ces motifs représentent des combinaisons d’intensités. C’est au moment du dessin que le programme choisit le motif et la palette d’après les texels visibles. Si aucun objet ni aucune arme ne peut recouvrir une paire de colonnes, le moteur l’écrit directement en mémoire vidéo. Sinon, il attend de les avoir dessinés.

Le prix de cette méthode se voit dans les [captures de départ](../README.md). La palette est ramenée à seize familles de quatre intensités, et deux bandes voisines partagent des attributs de couleur. On perd une partie des nuances du jeu PC, en particulier dans les zones sombres.

## Armes à l’écran

En R24, [classic.py](../classic.py) décode séparément le fusil au sol (`SHOTA0`), le fusil en main (`SHTGA0`) et la flamme (`SHTFA0`). Le pistolet et le fusil passent par la même fonction de projection dans [geometry.py](../geometry.py). Elle tient compte du point d’ancrage et de la transparence de chaque image. La pose au repos comporte 320 pixels opaques sur la grille de rendu, celle du tir 410.

La R24 conserve la cadence de tir du prototype et utilise deux poses par arme. Le cycle complet de réarmement du jeu PC reste absent. Galerie 68 fournit ses propres poses dans [shotgun.py](../shotgun.py).

La sélection de l’arme et l’état du tir déterminent ensemble la table des segments opaques et le masque à appliquer au décor. Les deux chemins de rendu, immédiat et différé, lisent cette même table. Une attaque sans cartouche ne produit aucune flamme de fusil. Les tables supplémentaires tiennent dans la banque fixe sans augmenter la taille de la ROM.

## Animation et combats

Les quatre soldats zombies et les deux Imps ont chacun leur rythme d’animation. Les poses A à D servent à marcher, E et F à tirer. Le constructeur décode les douze images frontales colonne par colonne en conservant la transparence. Il les place à la fin des deux premières banques commutables. Chaque pose a ses dimensions et son point d’ancrage. La zone que le joueur peut toucher reste stable d’une pose à l’autre.

Le tir du joueur est instantané. Le moteur choisit une cible dans le viseur en tenant compte de la profondeur. Il faut deux impacts au pistolet ou un au fusil. À court de munitions, on ne peut frapper qu’à 72 unités ou moins.

Une attaque ennemie retire huit points, dont trois au plus peuvent être absorbés par l’armure. On peut voir un ennemi tirer sans subir de dégâts si un obstacle bloque le tir ou si la cible est trop loin. Les adversaires patrouillent à proximité et n’attaquent que lorsqu’ils sont projetés à l’écran. La R23 ne simule ni poursuite hors champ ni trajectoire complète des projectiles.

## Plan mémoire du 68000

| Zone | Rôle |
|---|---|
| 0x001000 à 0x005fff | Code et données fixes du programme |
| 0x006000 à 0x00c3ff | Noyaux spécialisés et pentes |
| 0x020000 | En-tête de niveau et paramètres |
| 0x020400 | Pointeurs des poses par acteur et phase |
| 0x021000 | Fiches des 88 secteurs réservés |
| 0x0be000 et 0x0be400 | Segments et masques du pistolet |
| 0x0bf800 et 0x0bfc00 | Segments et masques du fusil |
| 0x100208 | État du joueur |
| 0x100300 | Masque de profondeur |
| 0x102000 | Colonnes de couleur |
| 0x108800 | Profondeurs |
| 0x200000 à 0x2fffff | Fenêtre de ROM commutable |
| 0x3c0000 | Ports de VRAM |

Ce sont les adresses vues par le 68000. Pour retrouver les octets dans le fichier `.neo`, tenez compte des 4 096 octets d’en-tête et de l’inversion des deux octets de chaque mot du programme.
