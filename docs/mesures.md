# Combien d’images par seconde sur E1M1 ?

[Accueil](../README.md) · [Moteur](moteur.md) · [Relevés au format CSV](budget.csv)

**Environ 14,7 images par seconde au pistolet et 14,8 en faisant le détour pour récupérer le fusil.** Dans le passage le plus lent, la cadence tombe à 9 images par seconde sur 24 changements d’écran. L’objectif de 20 images par seconde reste hors de portée de la R23.

Ces chiffres concernent E1M1 sur une version instrumentée de Geolith en mode MVS. Galerie 68 est beaucoup plus légère. Nous n’avons pas mesuré les performances sur une carte Neo Geo physique.

## Deux parcours jusqu’à la sortie

| Rejeu | Vues | Vues avec ennemi projeté | Moyenne (i/s) | Minimum sur 24 changements (i/s) | Cycles moyens de rendu |
|---|---:|---:|---:|---:|---:|
| R22 · pistolet | 2 428 | 600 | 14,7252 | 9,1046 | 808 949 |
| R23 · pistolet | 2 428 | 600 | 14,7147 | 9,0466 | 809 527 |
| R22 · détour au fusil | 2 462 | 632 | 14,7980 | 9,1046 | 804 916 |
| R23 · détour au fusil | 2 462 | 632 | 14,7875 | 9,0466 | 805 536 |

Dans les deux parties, le joueur visite les 76 secteurs accessibles et rejoint la sortie du secteur 70 avec 45 points de vie et 72 d’armure. Le moteur consulte les 88 fiches de secteur. On compte six ennemis neutralisés et onze attaques adverses par partie. Dans le second parcours, le joueur ramasse le fusil à la vue 936 et le sélectionne deux vues plus tard.

On a aussi laissé le joueur sur place pour vérifier la défaite. Il perd son dernier point de vie à la vue 702. Dans les trois cas, une pression sur **B** relance la partie.

## Pourquoi la moyenne a-t-elle si peu changé ?

Dans le secteur 34, le calcul du sol et du plafond profite des [nouvelles tables de projection](moteur.md). La vue 100 passe de 1 476 742 à 1 207 314 cycles, soit un gain de **18,2 %**. À 12 MHz, on dispose d’environ 600 000 cycles pour produire une image en un vingtième de seconde. Sur les 2 427 vues chronométrées du trajet au pistolet, 386 tiennent désormais dans ce budget, contre 359 en R22. Ce décompte ne couvre pas toute l’attente de synchronisation.

Ailleurs, deux coûts pèsent sur la moyenne.

- La vue 780, chargée en murs et en intersections, demande 1 471 082 cycles contre 1 461 244 en R22. C’est désormais la vue la plus lente.
- Sur les 600 vues du premier parcours où le moteur projette au moins un ennemi, le coût moyen passe de 848 533 à 859 695 cycles. On a conservé les dimensions et le point d’ancrage de chaque pose animée, quitte à perdre environ 0,01 i/s sur le parcours.

Le [CSV](budget.csv) permet de suivre ces essais. `ref` correspond à la R22, `axes23` à la première passe avec des silhouettes de contrôle, `final23` à l’essai avec des sprites redimensionnés et `native23` à la R23 retenue. La zone de combat reste identique dans la dernière version.

## Comment reproduire la comparaison des captures ?

La vue PC vient de Chocolate Doom 3.1.0, lancé avec le même WAD que le constructeur Neo Geo. Le réglage `screenblocks 10` affiche la scène sur toute la largeur et conserve la barre d’état. La capture utilise les 320 × 200 pixels du jeu avant mise à l’échelle. Sur Neo Geo, la capture Geolith fait 320 × 224 pixels.

Le joueur démarre en **(1056, −3616)**, face au nord. L’angle de 90° de la carte vaut 64 sur un tour de 256 unités dans IR68. Les captures précèdent le premier déplacement. Les deux moteurs gardent leur champ de vision, leur palette et leur propre affichage des compteurs.

## Comment avons-nous mesuré la cadence ?

Un pilote extérieur à la cartouche rejoue les commandes de la manette. Il laisse le jeu calculer la position, les dégâts et les changements de secteur. À chaque mise à jour, la sonde relève la position et l’orientation, le secteur, les compteurs d’objets et de combat, la progression et les cycles écoulés. Le chronométrage commence après la première vue et ne couvre pas intégralement toutes les interruptions.

À chaque balayage, on compare l’empreinte de l’écran à la précédente. Pour **N** images distinctes successives en **T** balayages entre la première et la dernière, on obtient **59,18 × (N − 1) / T** images par seconde. Le minimum du tableau correspond à la fenêtre de 24 changements consécutifs la plus lente.

On vérifie aussi que les états de jeu coïncident et qu’aucun rayon ne se perd. Avant de changer les graphismes des ennemis, on retrouve exactement les écrans et les profondeurs de référence. Une fois les nouvelles poses intégrées, chacun des deux parcours compte 306 écrans différents de la R22, tous avec au moins un ennemi projeté. L’animation fait également varier l’écran quand le joueur reste sur place.

Enfin, on a vérifié la présence d’un signal audio pour chaque commande sonore, soit 39 au pistolet, 41 au fusil et 12 dans la partie qui se termine par une défaite.

## Un test rapide avec Galerie 68

Démarrez sans toucher à la manette, puis maintenez **haut** et **A**. Dans notre essai, le joueur passe par les secteurs 29, 30 et 70. Il atteint la sortie à la vue 37 avec 92 points de vie et deux drones neutralisés. Ce court trajet permet de vérifier les commandes, les dégâts et le passage d’une salle à l’autre.

Nous avons aussi vérifié le constructeur public et le réassemblage du programme séparément. Le programme réassemblé est identique octet par octet à celui des deux cartouches. Les [empreintes de référence](construction.md) permettent de vérifier chaque ROM.
