# DOOM sur Neo Geo

Une adaptation de **Hangar (E1M1)**, le premier niveau de DOOM, pour la Neo Geo MVS. Le jeu est écrit en Rust et en assembleur 68000 avec [IR68](https://github.com/mindofillusion/ir68).

| PC · Chocolate Doom | Neo Geo · Geolith |
|:---:|:---:|
| ![Départ de Hangar sur PC, 320 × 200](docs/depart-pc.png) | ![Même position et même angle sur Neo Geo, 320 × 224](docs/depart-neogeo.png) |

Les premiers tests de dessin des murs s’appuyaient sur [Doom8088ST](https://github.com/FrenkelS/Doom8088ST) de Frenkel Smeijers. La version Neo Geo utilise son propre moteur à portails. Le 68000 à 12 MHz texture les murs, les sols et les plafonds en temps réel, puis compose l’image avec 80 bandes de sprites de quatre pixels de large.

## Jouer à Hangar

**[ROM Neo Geo (.neo)](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r24/IR68-E1M1-R24.neo)** · **[Archive MAME (.zip)](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r24/IR68-E1M1-R24-MAME.zip)** · [Instructions](docs/construction.md#lancement)

E1M1 est intégré à la cartouche. Aucun WAD à charger. Il vous faut un BIOS Neo Geo MVS.

| Fusil à pompe | Tir |
|:---:|:---:|
| ![Fusil à pompe avant le tir](docs/fusil-r24.png) | ![Flamme du fusil et cartouche consommée](docs/tir-r24.png) |

- Un seul niveau, jouable jusqu’à la sortie. Les deux parcours de test couvrent les 76 secteurs accessibles.
- Quatre soldats zombies et deux Imps. IA simplifiée et animations de face uniquement.
- Pistolet, fusil à pompe et corps à corps. Depuis la R24, le fusil en main et sa flamme proviennent des sprites du jeu.
- Munitions, soins, armure et dégâts. Les portes et le monte-charge se déclenchent automatiquement.
- Bruitages sur Z80, sans musique.

La scène est calculée en **80 × 84** et affichée en **320 × 224**. Sous Geolith, les deux parcours donnent **14,72 et 14,81 images/s** en moyenne, avec des passages à 9 images/s. Le jeu a aussi été testé sous MAME 0.276. Aucune mesure sur matériel physique.

## Commandes

| Manette | Action |
|---|---|
| ↑ / ↓ | Avancer / reculer |
| ← / → | Tourner |
| C + ← / → | Pas de côté |
| A | Tirer ou, sans munitions, frapper au corps à corps |
| B | Recommencer le niveau |
| D | Changer d’arme après avoir ramassé le fusil |

## Galerie 68

[ROM Neo Geo](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r24/Galerie-R24.neo) · [Archive MAME](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r24/Galerie-R24-MAME.zip)

Cette démo originale utilise le même moteur dans trois salles peuplées de six drones. Appuyez sur **D** dès le départ pour essayer le fusil de Galerie 68, puis rejoignez la salle verte.

## Développement

**Développement par Codex, l’agent de programmation d’OpenAI.** Sous la direction de [mindofillusion](https://github.com/mindofillusion), Codex a développé le portage Neo Geo, les bibliothèques Rust du projet et le [compilateur IR68](https://github.com/mindofillusion/ir68) qui cible le Motorola 68000. La révision R24 a été réalisée avec Codex basé sur GPT‑6.

- [Construction des ROM et réassemblage du programme](docs/construction.md)
- [Rendu sur 68000 et organisation de la mémoire](docs/moteur.md)
- [Mesures sous Geolith et contrôles MAME](docs/mesures.md)

## Crédits

- **id Software** — [DOOM](https://github.com/id-Software/DOOM), ses niveaux et ses graphismes.
- **Frenkel Smeijers** — [Doom8088](https://github.com/FrenkelS/Doom8088), [Doom8088ST](https://github.com/FrenkelS/Doom8088ST/tree/1b359d393c3cb51251e36e817ea349c0b7f33630) pour les premiers essais sur 68000 et [Doom64KB](https://github.com/FrenkelS/Doom64KB/releases/tag/v20260718) pour le modèle de distribution MAME.
- [Chocolate Doom](https://github.com/chocolate-doom/chocolate-doom) pour la capture PC, [Geolith](https://github.com/libretro/geolith-libretro) et [MAME](https://www.mamedev.org/) pour les essais Neo Geo.

## Licence

La [licence MIT](LICENSE) couvre le code et la documentation créés pour ce portage Neo Geo. Les contributions de tiers restent soumises à leurs licences respectives. Cette licence ne couvre pas les éléments de DOOM, notamment les niveaux, les graphismes et les sons, y compris lorsqu’ils sont intégrés aux ROM.
