# Peut-on faire tourner Doom sur une Neo Geo ?

| PC · Chocolate Doom | Neo Geo · IR68 R23 |
|:---:|:---:|
| ![Départ d’E1M1 sur PC face au bassin bleu](docs/depart-pc.png) | ![Même point de départ sur Neo Geo sous Geolith](docs/depart-neogeo.png) |
| 320 × 200 | 320 × 224 |

*Même WAD, même point de départ dans E1M1, même direction. Les deux captures sont entières, sans recadrage.*

**Oui, le premier niveau est jouable jusqu’à la sortie.** On peut faire le détour pour ramasser le fusil, prendre le monte-charge et affronter les six ennemis. Sur les deux parcours complets testés sous Geolith, la Neo Geo affiche en moyenne un peu moins de 15 images par seconde. On visait 20.

Le point de départ du projet, c’est **[Doom8088ST](https://github.com/FrenkelS/Doom8088ST) de [Frenkel Smeijers](https://github.com/FrenkelS)**. Pour les premiers essais sur 68000, on a repris sa façon de dessiner les murs colonne par colonne. Mais sur Neo Geo, comment afficher toute la pièce, sol et plafond compris, avec des sprites ?

On a fini par découper l’écran en 80 bandes verticales. À chaque mouvement, le 68000 détermine ce qu’on voit à travers les portes, lit les textures et compose les bandes à afficher. Aucune vue ni tuile du niveau n’est préparée à l’avance.

[Essayer Galerie 68](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r23/Galerie-R23.neo) · [Découvrir le moteur](docs/moteur.md) · [Consulter les mesures](docs/mesures.md) · [Reconstruire la ROM](docs/construction.md)

## Quelle ROM contient le premier niveau ?

**La cartouche E1M1 contient directement le niveau.** Le WAD ne sert qu’à la construction. Une fois la ROM créée, on peut la charger seule dans l’émulateur. C’est cette version qu’on voit à droite en haut de page et ci-dessous.

![Un soldat face au joueur dans le secteur 60 d’E1M1 sur Neo Geo](docs/e1m1-r23.png)

*Face à un soldat dans le secteur 60. Les quatre soldats et les deux démons utilisent les images du WAD, adaptées à la palette du moteur.*

Le [code de Doom publié par id Software](https://github.com/id-Software/DOOM) et les données du jeu sont distribués séparément. Nous n’avons pas trouvé d’autorisation de republier la carte et les graphismes dans une cartouche convertie. C’est pourquoi la ROM proposée au téléchargement contient **Galerie 68**, une petite démo originale qui fait tourner le même programme.

### Construire sa cartouche E1M1

Depuis la racine du dépôt, avec Python 3.10 ou plus récent et les archives `program.zip` et `alphabet.zip` fournies, lancez la commande suivante. Sous Windows, vous pouvez remplacer `python3` par `py -3`.

```sh
python3 -B build.py --wad "/chemin/vers/doom1.wad" --output ../IR68-E1M1-R23.neo
```

**Vérifiez votre WAD avant de commencer.** La R23 accepte uniquement le fichier utilisé pour les essais, un PWAD de 36 cartes et de 14 445 628 octets. Malgré son nom, il diffère du fichier de la version shareware. Le constructeur vérifie son empreinte SHA-256.

```text
77cd3852b5f7114ec64a07a1b1ef1f734736a13bbd186477c9111a7dd8c55f82
```

Les portes, le monte-charge et les banques de mémoire dépendent de cette version de la carte. Le [guide de construction](docs/construction.md) explique comment vérifier le résultat.

### Essayer Galerie 68 sans WAD

![Galerie 68 sur Neo Geo sous Geolith](docs/galerie.png)

Téléchargez [Galerie-R23.neo](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r23/Galerie-R23.neo) et ouvrez-la dans Geolith en mode MVS avec votre BIOS. Vous pouvez aussi utiliser un émulateur qui accepte les cartouches `.neo` avec 8 Mio de mémoire programme à banques commutables. Insérez un crédit et démarrez la partie.

Visez le premier drone et maintenez **A** en avançant. Traversez les trois salles jusqu’au milieu de la salle verte. Si **NIVEAU FINI** apparaît alors que le compteur indique seulement deux cibles sur six, c’est normal. Il suffit de rejoindre la sortie.

| Commande du joueur 1 | Action |
|---|---|
| Haut / bas | Avancer / reculer |
| Gauche / droite | Tourner |
| C + gauche / droite | Pas latéral |
| A | Tirer ou, à court de munitions, frapper au corps à corps |
| B | Recommencer immédiatement |
| D | Changer d’arme après avoir ramassé le fusil dans E1M1 |

## Où s’arrête cette expérience ?

Seul E1M1 a été adapté. Les deux parcours ont couvert les 76 secteurs accessibles. Les six portes s’ouvrent automatiquement et le monte-charge dessert deux hauteurs. On peut ramasser des bonus et de l’armure, subir des dégâts, mourir et recommencer. Les ennemis se déplacent et tirent, mais on les voit toujours de face. Le fusil change les dégâts et les munitions, tout en gardant le dessin du pistolet. Les combats, la physique et les déclencheurs restent simplifiés.

## Pour aller voir le code

- [La boucle de jeu en Rust](src/view.rs) lit la manette et gère les objets, les adversaires et les combats. [view.s](src/view.s) en donne la version assembleur utilisable pour la reconstruction.
- [Le rendu 68000](src/ratio.s) parcourt les secteurs et dessine la scène. [startup.s](src/startup.s) s’occupe du démarrage, de l’affichage et des compteurs. [Le Z80](src/effects.asm) joue les bruitages.
- [build.py](build.py) réunit le programme et le niveau choisi. Pour changer le plan de Galerie 68 ou redessiner ses drones, commencez par [arena.py](arena.py).

## Crédits

Merci à **Frenkel Smeijers** pour [Doom8088](https://github.com/FrenkelS/Doom8088) et son adaptation au Motorola 68000, [Doom8088ST, dans la révision étudiée](https://github.com/FrenkelS/Doom8088ST/tree/1b359d393c3cb51251e36e817ea349c0b7f33630). **id Software** a créé [Doom](https://github.com/id-Software/DOOM). La capture PC provient de [Chocolate Doom](https://github.com/chocolate-doom/chocolate-doom). Le moteur Neo Geo a été développé avec [IR68](https://github.com/mindofillusion/ir68) et testé sous Geolith.

Ce projet indépendant n’est affilié ni à id Software ni à SNK. Doom et Neo Geo appartiennent à leurs titulaires respectifs. Le dépôt ne fournit ni WAD ni BIOS et n’ajoute aucune licence générale de réutilisation.
