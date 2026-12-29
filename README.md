# DOOM sur Neo Geo

Une adaptation de **Hangar (E1M1)**, le premier niveau de DOOM, pour la Neo Geo MVS. Le jeu est écrit en Rust et en assembleur 68000 avec [IR68](https://github.com/mindofillusion/ir68).

| PC · Chocolate Doom | Neo Geo · Geolith |
|:---:|:---:|
| ![Départ de Hangar sur PC, 320 × 200](docs/depart-pc.png) | ![Même position et même angle sur Neo Geo, 320 × 224](docs/depart-neogeo.png) |

Les premiers tests de dessin des murs s’appuyaient sur [Doom8088ST](https://github.com/FrenkelS/Doom8088ST) de Frenkel Smeijers. La version Neo Geo utilise son propre moteur à portails. Le 68000 à 12 MHz texture les murs, les sols et les plafonds en temps réel, puis compose l’image avec 80 bandes de sprites de quatre pixels de large.

## Jouer

- **[Galerie 68](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r23/Galerie-R23.neo)** — démo autonome du moteur, avec trois salles et six drones. Ouvrir la ROM dans Geolith en mode MVS avec votre BIOS.
- **[DOOM – E1M1](docs/construction.md#e1m1)** — ROM à construire avec votre exemplaire du PWAD indiqué dans le guide. Le WAD shareware standard est incompatible.

## Hangar sur Neo Geo

![Combat dans le couloir bleu de Hangar sur Neo Geo](docs/e1m1-r23.png)

- Un seul niveau, jouable jusqu’à la sortie. Les deux parcours de test couvrent les 76 secteurs accessibles.
- Quatre soldats zombies et deux Imps. IA simplifiée et animations de face uniquement.
- Pistolet, fusil à pompe et corps à corps. Le fusil utilise encore le dessin du pistolet.
- Munitions, soins, armure et dégâts. Les portes et le monte-charge se déclenchent automatiquement.
- Bruitages sur Z80, sans musique.

La scène est calculée en **80 × 84** et affichée en **320 × 224**. Sur les deux parcours complets sous Geolith, la R23 tourne à **14,7 et 14,8 images/s** en moyenne, avec des passages à 9 images/s. Cette dernière version du prototype n’a été testée qu’en émulation.

## Commandes

| Manette | Action |
|---|---|
| ↑ / ↓ | Avancer / reculer |
| ← / → | Tourner |
| C + ← / → | Pas de côté |
| A | Tirer ou, sans munitions, frapper au corps à corps |
| B | Recommencer le niveau |
| D | Changer d’arme après avoir ramassé le fusil |

## Construction

Python 3.10 ou plus récent suffit pour assembler la démo à partir du programme fourni.

```sh
python3 -B build.py --output Galerie.neo
```

- [Construction des ROM et réassemblage du programme](docs/construction.md)
- [Rendu sur 68000 et organisation de la mémoire](docs/moteur.md)
- [Mesures sous Geolith et comparaison avec le PC](docs/mesures.md)

## Crédits

- **id Software** — [DOOM](https://github.com/id-Software/DOOM).
- **Frenkel Smeijers** — [Doom8088](https://github.com/FrenkelS/Doom8088) et [Doom8088ST](https://github.com/FrenkelS/Doom8088ST/tree/1b359d393c3cb51251e36e817ea349c0b7f33630). Son autre projet [Doom64KB](https://github.com/FrenkelS/Doom64KB) propose aussi une version Neo Geo.
- [Chocolate Doom](https://github.com/chocolate-doom/chocolate-doom) pour la capture PC et [Geolith](https://github.com/libretro/geolith-libretro) pour les essais Neo Geo.
