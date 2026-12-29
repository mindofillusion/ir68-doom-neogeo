# Mesures de la révision 23

[Accueil](../README.md) · [Détails du moteur](moteur.md) · [Données agrégées CSV](budget.csv)

Les chiffres de performance ci-dessous concernent **E1M1 importé localement**, qui est nettement plus chargé que la démonstration publique. Les mesures proviennent d’une version instrumentée de Geolith en mode MVS. Aucune mesure sur carte physique.

## Résultat des parties

| Rejeu | Vues | Dont vues avec ennemi projeté | Moyenne visible | Minimum sur 24 changements | Cycles moyens de rendu |
|---|---:|---:|---:|---:|---:|
| R22 · pistolet | 2 428 | 600 | 14,7252 | 9,1046 | 808 949 |
| R23 · pistolet | 2 428 | 600 | 14,7147 | 9,0466 | 809 527 |
| R22 · détour au fusil | 2 462 | 632 | 14,7980 | 9,1046 | 804 916 |
| R23 · détour au fusil | 2 462 | 632 | 14,7875 | 9,0466 | 805 536 |

Les deux parties arrivent à la sortie du secteur 70 après avoir parcouru les 76 secteurs accessibles recensés. Les 88 fiches de secteur sont sollicitées au cours du trajet. Six adversaires sont neutralisés, avec onze attaques adverses. Les deux parties se terminent avec 45 points de vie et 72 d’armure. Le fusil est récupéré à la vue 936 et sélectionné à la vue 938. Le parcours de défaite atteint zéro point de vie à la vue 702. B réinitialise la partie dans les trois scénarios.

## Ce que les optimisations ont changé

- La vue 100 du secteur 34 passe de 1 476 742 à 1 207 314 cycles, soit 18,2 % de moins. L’accélération de certaines hauteurs bénéficie surtout à ce passage.
- Le nouveau pic est la vue 780 avec 1 471 082 cycles. Cette vue demandait 1 461 244 cycles en R22. Elle reste coûteuse en murs et en intersections.
- Avec les poses animées et leurs dimensions propres, les 600 vues du premier parcours comportant au moins un ennemi projeté passent de 848 533 à 859 695 cycles en moyenne. La cadence moyenne perd environ 0,01 i/s. La fidélité des adversaires a été privilégiée.
- À 12 MHz, un rendu à 20 i/s correspond à un budget indicatif de 600 000 cycles. Sur le trajet au pistolet, 386 des 2 427 vues chronométrées respectent ce budget, contre 359 auparavant. Le budget n’inclut pas toute l’attente de synchronisation.

Le CSV conserve les variantes. `ref` représente la R22, `axes23` la première passe avec silhouettes de contrôle, `final23` un essai intermédiaire avec sprites redimensionnés et `native23` la révision livrée. L’ancienne zone de combat reste utilisée dans la version finale. Chaque pose a maintenant ses propres dimensions et son point d’ancrage.

## Comment lire les chiffres

1. Un pilote externe rejoue des commandes de manette. Il ne force ni position, ni état de vie, ni mémoire de jeu. Aucun pilote de rejeu ne réside dans la cartouche.
2. Après chaque mise à jour, la sonde enregistre la pose, le secteur, les compteurs d’objets et de combat, les marqueurs de progression et le nombre de cycles mesuré. Les intervalles entre deux publications excluent la première vue et ne constituent pas une mesure intégrale de toutes les interruptions.
3. Les empreintes des écrans permettent de repérer les changements au rythme de 59,18 Hz. Pour N vues distinctes successives et T balayages entre la première et la dernière, la cadence vaut 59,18 × (N − 1) / T. La fenêtre la plus lente porte sur 24 changements successifs.
4. Le banc vérifie l’identité des états du jeu et l’absence de rayon perdu. La variante sans changement artistique restitue les écrans et les profondeurs de référence. Dans la version livrée, les 306 différences d’écran de chaque parcours complet sont sur des vues avec au moins un ennemi projeté. Les silhouettes animées produisent aussi davantage de changements d’écran lorsque le joueur attend sur place.
5. Les commandes sonores ont été comparées par vue. Le signal est présent pour les 39 commandes du trajet au pistolet, les 41 du trajet au fusil et les 12 de la défaite.

## Vérification de Galerie 68

Le scénario de contrôle démarre sans bouton, puis maintient haut et A. Sur la révision publiée, le joueur traverse les secteurs 29, 30 et 70. Il atteint la sortie à la vue 37 avec 92 points de vie et deux drones neutralisés. Le choix de ce trajet court permet de vérifier rapidement la manette, les dégâts et le changement de salle. Ce trajet n’évalue pas toutes les trajectoires possibles.

Le constructeur public et le réassemblage de la partie programme ont été vérifiés séparément. La sortie du script de réassemblage est identique octet par octet au programme utilisé pour construire les deux cartouches.

**SHA-256 de Galerie-R23.neo**

```text
7e696eb01c5b795ca39042507e78878385149b98056e7cd4be5150d0cbc4b2ee
```

