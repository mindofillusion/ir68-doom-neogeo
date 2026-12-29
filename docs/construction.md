# Lancer et construire les ROM Neo Geo

[Accueil](../README.md) · [Moteur](moteur.md) · [Mesures](mesures.md)

## Lancement

Les [cartouches R24](https://github.com/mindofillusion/ir68-doom-neogeo/releases/tag/r24) sont prêtes à jouer. Aucun WAD externe ni outil de compilation n’est nécessaire. Le BIOS MVS doit être fourni séparément.

### Geolith

Ouvrir `IR68-E1M1-R24.neo` ou `Galerie-R24.neo` en mode MVS. Si le BIOS le demande, insérer un crédit et appuyer sur Start. Voir les [commandes](../README.md#commandes).

### MAME

Extraire l’archive de distribution dans un dossier dédié. Elle contient `neogeo.xml` et un second ZIP à garder intact. Chaque cartouche a sa propre liste. Utiliser un dossier différent par cartouche pour conserver les deux fichiers XML sans écraser celui de MAME.

Exemple sous Linux depuis le dossier contenant le XML et le ZIP du jeu. Adapter le chemin du répertoire qui contient le BIOS `neogeo.zip`.

```sh
mame neogeo -hashpath . -rompath ".;/chemin/vers/bios" -cart1 ir68e1m1
```

Sous Windows, depuis PowerShell avec MAME dans le PATH, le même lancement s’écrit ainsi.

```powershell
mame.exe neogeo -hashpath . -rompath ".;C:\MAME\roms" -cart1 ir68e1m1
```

Pour Galerie 68, utiliser le dossier de son archive et remplacer `ir68e1m1` par `gal68`. Les deux configurations ont été testées avec MAME 0.276 sous Linux. Pour contrôler le jeu sans le démarrer, remplacer `-cart1 ir68e1m1` par `-verifysoftware`.

## Construction

Les deux versions utilisent le même programme 68000, la même police et les mêmes bruitages. Seules les données de jeu changent.

### Prérequis

- Python 3.10 ou plus récent, sans paquet supplémentaire.
- Une copie du dépôt avec `program.zip` et `alphabet.zip`. Laisser les deux archives compressées.
- Uniquement pour E1M1, le [PWAD compatible](#e1m1).

Lancer les commandes à la racine du dépôt. Sous Windows, remplacer `python3` par `py -3` si nécessaire. Choisir un nom de sortie libre. Le script refuse d’écraser un fichier existant et exige que les assertions Python soient actives.

### Galerie 68

```sh
python3 -B build.py --output Galerie.neo
```

[La démo précompilée](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r24/Galerie-R24.neo) fonctionne sans WAD. Les salles, les textures et les drones sont définis dans [arena.py](../arena.py).

### E1M1

La construction de la R24 prend en charge **un seul PWAD de 36 cartes**. Le fichier porte le nom `doom1.wad`, comme celui de la version shareware. Le WAD shareware standard est incompatible.

| Fichier accepté | Valeur |
|---|---|
| Type | PWAD |
| Taille | 14 445 628 octets |
| SHA-256 | `77cd3852b5f7114ec64a07a1b1ef1f734736a13bbd186477c9111a7dd8c55f82` |

Sous Linux, vérifier le fichier avec `sha256sum doom1.wad`. Sous PowerShell, utiliser `Get-FileHash .\doom1.wad -Algorithm SHA256`.

```sh
python3 -B build.py --wad "/chemin/vers/doom1.wad" --output IR68-E1M1-R24.neo
```

[build.py](../build.py) lit uniquement la carte E1M1 et les ressources nécessaires au jeu. Il convertit les textures et les animations, puis les intègre à la ROM. Les numéros de secteur utilisés pour les portes et le monte-charge dépendent de la carte. La répartition des textures entre les banques dépend aussi du contenu du WAD. [classic.py](../classic.py) vérifie donc l’empreinte avant la conversion.

### Archives MAME

```sh
python3 -B mame.py IR68-E1M1-R24.neo --output IR68-E1M1-R24-MAME.zip
python3 -B check_mame.py IR68-E1M1-R24.neo
```

Les deux commandes s’appliquent aussi à `Galerie-R24.neo`. [mame.py](../mame.py) reconnaît les deux empreintes R24 ci-dessous. Il découpe les 8 Mio de programme en huit banques et sépare les octets pairs et impairs des graphismes. Le ZIP interne contient treize composants. [check_mame.py](../check_mame.py) contrôle les empreintes, recompose le contenu de la cartouche hors en-tête et vérifie les quatre poses des armes. Le ZIP doit être à côté de la ROM, avec le même nom suivi de `-MAME.zip`.

## Vérification

Le script affiche l’empreinte SHA-256 du résultat. Les deux cartouches de référence font chacune 11 800 576 octets. L’empreinte d’un ZIP reconstruit peut varier selon la bibliothèque de compression. Pour comparer une reconstruction aux fichiers publiés, vérifier les ROM décompressées avec `check_mame.py`.

| Cartouche | SHA-256 |
|---|---|
| Galerie 68 | `b48bda792dbd1b54ec4ba3bbae22e0e176f227ebb2e2c5abafb6fbdcd66d8e42` |
| E1M1 | `31458c5ee47e09efed4dc09ced2d81a68744eed7e55cdd2903f3ebdc187b7d23` |

## Fichiers du projet

| Entrée | Contenu |
|---|---|
| program.zip | Viewer.neo, programme de base, police FIX et effets Z80, sans niveau |
| alphabet.zip | C.bin, alphabet de rendu de 2 Mio réutilisé par tous les niveaux |
| arena.py et shotgun.py | Génération des salles, murs, drones et arme de Galerie 68 |
| classic.py | Lecture locale des ressources du PWAD décrit ci-dessus |
| geometry.py | Conversion des secteurs, directions, textures, collisions et arêtes |
| level.py et links.py | Positions, portes et deux états du monte-charge du niveau importé |
| planes.py et axes.py | Coefficients et corrections de projection |
| actors.py | Répartition des poses animées entre deux banques |

## Réassemblage du programme

Le réassemblage nécessite Bash, Python et les outils suivants.

| Outil | Commande par défaut | Variable |
|---|---|---|
| GNU binutils pour m68k | Préfixe `m68k-linux-gnu-` | `CROSS_COMPILE` |
| vasm, syntaxe Motorola | `vasmm68k_mot` | `VASM` |
| Pasmo pour le Z80 | `pasmo` | `PASMO` |

Le répertoire `../objets-r24` doit être neuf.

```sh
bash src/rebuild.sh ../objets-r24
python3 -B build.py --program ../objets-r24/Viewer.neo --output Galerie-source.neo
```

[rebuild.sh](../src/rebuild.sh) assemble [view.s](../src/view.s) et [ratio.s](../src/ratio.s) avec le plan mémoire [map.ld](../src/map.ld). Il récupère les points d’entrée dans la table des symboles avant d’assembler [le démarrage](../src/startup.s) et [les bruitages](../src/effects.asm).

`Viewer.neo` ne contient aucun niveau. L’option `--program` remplace le programme de `program.zip` par ce binaire. Elle peut se combiner avec `--wad`.

## Sources Rust

La boucle de jeu en Rust `no_std` se trouve dans [view.rs](../src/view.rs). La version publique se réassemble depuis [view.s](../src/view.s). Pour régénérer ce fichier après avoir modifié le Rust, il faut la chaîne m68k complète de l’atelier IR68, avec ses corrections de registres d’adresse et d’indicateurs de condition. Le [compilateur public](https://github.com/mindofillusion/ir68) ne couvre pour l’instant qu’une partie de cette chaîne.

Pour vérifier les types avec les fonctions autonomes de [portable.rs](../src/portable.rs), utiliser par exemple rustc 1.85.1. Cette commande produit uniquement les métadonnées Rust.

```sh
rustc --edition 2021 --crate-type lib --cfg 'feature="standalone"' -C panic=abort -O --emit=metadata src/view.rs -o view.rmeta
```

## Données de jeu

Le constructeur extrait les ressources d’E1M1 du fichier fourni lors de la construction. Le WAD complet et les BIOS sont absents des archives. Galerie 68 utilise ses propres graphismes. Projet indépendant, sans affiliation avec id Software ou SNK. La publication ne confère aucun droit supplémentaire sur les données du jeu.
