# IR68 · Un moteur à portails sur Neo Geo

**R23 · Fin de la preuve de concept** &nbsp; | &nbsp; [ROM Galerie 68](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r23/Galerie-R23.neo) &nbsp; | &nbsp; [Comment ça marche](docs/moteur.md) &nbsp; | &nbsp; [Résultats et limites](docs/mesures.md)

![Galerie 68, capture du jeu sous Geolith](docs/galerie.png)

Le projet explore une question précise. Peut-on parcourir à la manette un niveau à la première personne, avec sols, plafonds, murs texturés et combats, sur un Motorola 68000 à 12 MHz et le matériel graphique de la Neo Geo ?

Le programme associe du Rust `no_std`, le compilateur IR68, des routines 68000 et un petit pilote Z80. La carte et les ressources sont préparées sur l’ordinateur. La console déplace le joueur, traverse les ouvertures, choisit les texels, résout les masques de profondeur et construit les bandes vidéo pendant la partie.

## Deux façons de l’essayer

### Jouer tout de suite

**Galerie 68** est la cartouche publique autonome. Elle contient trois salles, six drones, une arme, des dégâts et une sortie. Les dessins, textures et salles de cette démonstration sont générés par [arena.py](arena.py). Elle utilise le même programme que l’expérience sur E1M1. Elle n’intègre aucune carte, texture, animation, musique ou donnée sonore de DOOM.

Charger [Galerie-R23.neo](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r23/Galerie-R23.neo) dans un émulateur compatible avec les cartouches `.neo` à banques de 8 Mio. Les essais ont été effectués sous Geolith en mode MVS. Fournir son propre BIOS. Insérer un crédit et lancer la partie selon les réglages de l’émulateur.

| Commande du joueur 1 | Action |
|---|---|
| Haut / bas | Avancer / reculer |
| Gauche / droite | Tourner |
| C + gauche / droite | Pas latéral |
| A | Tirer, ou frapper à courte portée à vide |
| B | Recommencer immédiatement |
| D | Changer d’arme après avoir ramassé le fusil dans le niveau importé |

Pour une première partie, viser le drone en face, maintenir A, avancer vers la salle verte puis traverser sa partie centrale. Le compteur CIBLES n’a pas à atteindre six pour sortir. Le message **NIVEAU FINI** confirme la victoire. Rester devant un adversaire permet de voir l’effet des dégâts.

### Construire une cartouche localement

Télécharger les sources avec les deux archives `program.zip` et `alphabet.zip`. Le constructeur utilise uniquement la bibliothèque standard de Python 3.10 ou plus récent. La sortie doit être un fichier neuf. Aucun téléchargement, accès réseau ou BIOS n'est nécessaire pour la construction.

```sh
python3 -B build.py --output Galerie.neo
```

Sous Windows, remplacer `python3` par `py -3` si nécessaire.

Le second mode importe **E1M1** depuis une copie locale compatible fournie par le joueur. Le programme extrait les ressources dont il a besoin. Il ne faut publier ni cette entrée ni les sorties contenant ses données sans les droits correspondants.

```sh
python3 -B build.py --wad "/chemin/vers/doom1.wad" --output Partie-locale.neo
```

Le fichier d’étude est un **PWAD de 14 445 628 octets**, avec 36 cartes. Son nom sur disque ne permet pas de reconnaître sa version. Le constructeur exige l’empreinte SHA-256 suivante.

```text
77cd3852b5f7114ec64a07a1b1ef1f734736a13bbd186477c9111a7dd8c55f82
```

Un autre fichier, y compris le WAD shareware habituel, est refusé. Les identifiants des secteurs, les tailles des banques et le traitement des mécanismes sont propres à cette entrée. Retirer le contrôle d’empreinte ne rendrait pas un autre WAD compatible.

## Jusqu’où va le portage ?

La partie locale comporte six adversaires, du tir, des dégâts, des bonus, une armure, deux modes d’arme, six portes automatiques, un monte-charge à deux positions, une défaite, une sortie et la reprise. Deux parcours automatisés couvrent les 76 secteurs accessibles recensés. Les personnages emploient des poses frontales animées. L’intelligence artificielle, la physique, les armes et les déclencheurs restent simplifiés. Le second mode d’arme conserve le dessin du premier dans le viseur.

Le niveau a servi à mesurer les limites de la machine. **Les 20 images de jeu par seconde ne sont pas tenues.** Voir les [mesures](docs/mesures.md) avant de comparer avec le rythme de balayage de la console. Le POC s’arrête à cette révision.

## Lire ou reconstruire le programme

- [src/view.rs](src/view.rs) contient la boucle de jeu, les commandes, les objets, les acteurs et la logique de combat.
- [src/ratio.s](src/ratio.s) contient le parcours des secteurs et le rendu 68000. [src/view.s](src/view.s) est la sortie assembleur rendue autonome pour la reconstruction.
- [src/startup.s](src/startup.s) gère le démarrage, le changement de page et le HUD. [src/effects.asm](src/effects.asm) pilote les bruitages.
- [build.py](build.py) relie le programme au contenu choisi. [docs/moteur.md](docs/moteur.md) détaille les tables, la mémoire et le chemin d’un pixel.
- [docs/construction.md](docs/construction.md) décrit les outils, les commandes et les limites de reproductibilité.

## Périmètre de publication

Projet technique indépendant, sans affiliation avec id Software ou SNK. DOOM et Neo Geo appartiennent à leurs titulaires respectifs. Le [dépôt historique du code de DOOM](https://github.com/id-Software/DOOM) distingue le code et les données de jeu. Aucun BIOS, WAD ou fichier de portage commercial n’accompagne cette publication. Aucune licence générale de réutilisation n’est ajoutée à ce dépôt.
