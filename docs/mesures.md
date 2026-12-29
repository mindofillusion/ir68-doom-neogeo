# Performances sur E1M1

[Accueil](../README.md) · [Moteur](moteur.md) · [Relevés R22 et R23](budget.csv)

## R24

Deux parcours complets sous Geolith en mode MVS. Les moyennes portent sur les changements visibles à l’écran, entre la première vue et la victoire. Les deux parties ont également été rejouées sous MAME 0.276. Aucun essai sur matériel physique.

| Parcours | Vues | Balayages entre la première et la dernière vue | Moyenne (i/s) | Min. sur 24 intervalles (i/s) |
|---|---:|---:|---:|---:|
| Pistolet | 2 428 | 9 760 | 14,7162 | 9,0466 |
| Détour au fusil | 2 462 | 9 835 | 14,8085 | 9,0466 |

Les deux parties se terminent avec six ennemis neutralisés, 45 points de vie et 72 d’armure. Les commandes de manette proviennent des deux parcours de la R23. À chaque vue, la position, la direction, le secteur et les compteurs de combat correspondent au parcours de référence. Aucun rayon perdu sous Geolith.

Sur le second trajet, le joueur ramasse le fusil à la vue 936 et le sélectionne à la vue 938. Le tir de la vue 2 377 fait passer le compteur de 48 à 47 cartouches. Les [captures du README](../README.md) montrent le fusil avant et pendant ce tir.

MAME vérifie les treize composants de chaque cartouche. La sonde de test lit l’état du jeu et fournit uniquement les commandes de manette. Les essais MAME ont été faits sans sortie sonore.

## Historique des versions R22 et R23

| Rejeu | Vues | Avec ennemi à l’écran | Moyenne (i/s) | Min. sur 24 intervalles (i/s) | Cycles moyens de rendu |
|---|---:|---:|---:|---:|---:|
| R22 · pistolet | 2 428 | 600 | 14,7252 | 9,1046 | 808 949 |
| R23 · pistolet | 2 428 | 600 | 14,7147 | 9,0466 | 809 527 |
| R22 · détour au fusil | 2 462 | 632 | 14,7980 | 9,1046 | 804 916 |
| R23 · détour au fusil | 2 462 | 632 | 14,7875 | 9,0466 | 805 536 |

La R23 atteint **14,7 à 14,8 images/s** en moyenne. Le passage le plus lent descend à **9,05 images/s**. Le jeu reste sous l’objectif de 20 images/s sur les deux parcours.

| Contrôle | Résultat R23 |
|---|---|
| Exploration | 76 secteurs accessibles visités sur chaque trajet, 88 fiches consultées |
| Combat | 6 ennemis tués et 11 attaques ennemies par trajet |
| Sortie | Secteur 70, 45 points de vie et 72 d’armure |
| Parcours au fusil | Ramassage à la vue 936, changement d’arme à la vue 938 |
| Défaite en restant immobile | Dernier point de vie perdu à la vue 702 |
| Nouvelle partie | Bouton B testé après chaque victoire et après la défaite |

### Coût du rendu sur 68000 en R23

Dans le secteur 34, le calcul du sol et du plafond profite des [nouvelles tables de projection](moteur.md). La vue 100 passe de 1 476 742 à 1 207 314 cycles, soit un gain de **18,2 %**. À 12 MHz, on dispose d’environ 600 000 cycles pour produire une image en un vingtième de seconde. Sur les 2 427 vues chronométrées du trajet au pistolet, 386 tiennent désormais dans ce budget, contre 359 en R22. Ce décompte ne couvre pas toute l’attente de synchronisation.

- La vue 780, chargée en murs et en intersections, demande 1 471 082 cycles contre 1 461 244 en R22. C’est désormais la vue la plus lente.
- Sur les 600 vues du premier parcours où le moteur projette au moins un ennemi, le coût moyen passe de 848 533 à 859 695 cycles. On a conservé les dimensions et le point d’ancrage de chaque pose animée, quitte à perdre environ 0,01 i/s sur le parcours.

Le [CSV](budget.csv) permet de suivre ces essais. `ref` correspond à la R22, `axes23` à la première passe avec des silhouettes de contrôle, `final23` à l’essai avec des sprites redimensionnés et `native23` à la R23 retenue. La zone de combat reste identique dans la dernière version.

## Captures PC et Neo Geo

La vue PC vient de Chocolate Doom 3.1.0, lancé avec le même WAD que le constructeur Neo Geo. Le réglage `screenblocks 10` affiche la scène sur toute la largeur et conserve la barre d’état. La capture utilise les 320 × 200 pixels du jeu avant mise à l’échelle. Sur Neo Geo, la capture Geolith fait 320 × 224 pixels.

Le joueur démarre en **(1056, −3616)**, face au nord. L’angle de 90° de la carte vaut 64 sur un tour de 256 unités dans IR68. Les captures précèdent le premier déplacement. Les deux moteurs gardent leur champ de vision, leur palette et leur propre affichage des compteurs.

## Protocole de mesure sous Geolith

Un pilote extérieur à la cartouche rejoue les commandes de la manette. Il laisse le jeu calculer la position, les dégâts et les changements de secteur. À chaque mise à jour, la sonde relève la position et l’orientation, le secteur, les compteurs d’objets et de combat, la progression et les cycles écoulés. Le chronométrage commence après la première vue et ne couvre pas intégralement toutes les interruptions.

À chaque balayage, on compare l’empreinte de l’écran à la précédente. Pour **N** images distinctes successives en **T** balayages entre la première et la dernière, on obtient **59,18 × (N − 1) / T** images par seconde. Le minimum du tableau correspond à la fenêtre de 24 changements consécutifs la plus lente.

### Comparaison R22 et R23

On vérifie aussi que les états de jeu coïncident et qu’aucun rayon ne se perd. Avant de changer les graphismes des ennemis, on retrouve exactement les écrans et les profondeurs de référence. Une fois les nouvelles poses intégrées, chacun des deux parcours compte 306 écrans différents de la R22, tous avec au moins un ennemi projeté. L’animation fait également varier l’écran quand le joueur reste sur place.

Enfin, on a vérifié la présence d’un signal audio pour chaque commande sonore, soit 39 au pistolet, 41 au fusil et 12 dans la partie qui se termine par une défaite.

## Galerie 68

Le test démarre sans entrée, puis maintient **haut** et **A**. Le joueur passe par les secteurs 29, 30 et 70. Il atteint la sortie à la vue 37 avec 92 points de vie et deux drones neutralisés. La R24 reproduit ce résultat sous Geolith et MAME. Un essai supplémentaire sous MAME vérifie la sélection du fusil par D, le passage de huit à sept cartouches après un tir et le retour à l’arme de départ.

Nous avons aussi vérifié le constructeur public et le réassemblage du programme séparément. Le programme réassemblé est identique octet par octet à celui des deux cartouches. Les [empreintes de référence](construction.md) permettent de vérifier chaque ROM.
